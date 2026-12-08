import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:colonia_front_app/data/repositories/auth_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:colonia_front_app/config/game_config.dart';
import 'package:colonia_front_app/data/services/api/avatar_service.dart';
import 'package:colonia_front_app/data/services/local_storage_service.dart';
import 'package:colonia_front_app/domain/models/avatar_item.dart';

class AvatarItemRepository extends ChangeNotifier {
  final LocalStorageService _localStorageService;
  final AvatarService _avatarService;

  List<AvatarItem> _catalogItems = [];
  List<AvatarInventoryItem> _myInventory = [];
  bool _isLoading = false;

  AvatarItemRepository({
    LocalStorageService? localStorageService,
    required this._avatarService,
  }) : _localStorageService = localStorageService ?? LocalStorageService();

  String get baseModelPath => GameConfig.baseModelPath;

  List<AvatarItem> get availableAvatarItems => List.unmodifiable(_catalogItems);

  List<AvatarInventoryItem> get myInventory => List.unmodifiable(_myInventory);
  bool get isLoading => _isLoading;

  Future<List<String>> getEquippedModelPaths({UserAvatar? avatar}) async {
    final userAvatar = avatar ?? AuthRepository.instance.currentUser?.avatar;
    final ids = userAvatar?.equippedModelIds ?? [];
    if (ids.isEmpty) return [];

    final storedModels = await getStoredItemModels();
    final paths = <String>[];
    for (final id in ids) {
      final model = storedModels.where((m) => m.id == id).firstOrNull;
      if (model != null && model.filePath.isNotEmpty) {
        paths.add(model.filePath);
      }
    }
    return paths;
  }

  Future<List<AvatarItem>> fetchCatalogItems() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await _avatarService.listAvatarItems();
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        _catalogItems = data
            .where((json) => json != null && json is Map<String, dynamic>)
            .map((json) => AvatarItem.fromJson(json as Map<String, dynamic>))
            .toList();
        notifyListeners();
        return _catalogItems;
      }
    } catch (e, stack) {
      debugPrint('AvatarItemRepository: Error fetching catalog items: $e\n$stack');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return availableAvatarItems;
  }

  Future<List<AvatarInventoryItem>> fetchMyInventory() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await _avatarService.getMyAvatarInventory();
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        _myInventory = data
            .where((json) => json != null && json is Map<String, dynamic>)
            .map((json) => AvatarInventoryItem.fromJson(json as Map<String, dynamic>))
            .toList();
        notifyListeners();
        return _myInventory;
      }
    } catch (e, stack) {
      debugPrint('AvatarItemRepository: Error fetching inventory: $e\n$stack');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return _myInventory;
  }

  Future<AvatarUpdateResponse?> updateAvatar({
    int? head,
    int? neck,
    int? body,
    int? footwear,
    int? color,
    String? thumbnailUrl,
  }) async {
    _isLoading = true;
    notifyListeners();
    try {
      final updateData = <String, dynamic>{};
      if (thumbnailUrl != null) {
        updateData['user_thumbnail'] = thumbnailUrl;
      }
      if (head != null || neck != null || body != null || footwear != null || color != null || thumbnailUrl == null) {
        updateData['avatar_head'] = head;
        updateData['avatar_neck'] = neck;
        updateData['avatar_body'] = body;
        updateData['avatar_footwear'] = footwear;
        if (color != null) updateData['avatar_color'] = color;
      }

      final response = await _avatarService.updateAvatar(updateData);
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final updateResponse = AvatarUpdateResponse.fromJson(data);
        notifyListeners();
        return updateResponse;
      } else {
        debugPrint('AvatarItemRepository: Error updating avatar: ${response.statusCode} - ${response.body}');
      }
    } catch (e, stack) {
      debugPrint('AvatarItemRepository: Error updating avatar: $e\n$stack');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return null;
  }

  Future<bool> isModelDownloaded(int modelId) async {
    final path = await getStoredModelPath(modelId);
    if (path == null) return false;
    final file = File(path);
    return file.existsSync() && file.lengthSync() > 0;
  }

  Future<List<AvatarItem>> getMissingModels({List<AvatarItem>? items}) async {
    final catalog = items ?? await fetchCatalogItems();
    final List<AvatarItem> missingItems = [];
    for (final item in catalog) {
      final isDownloaded = await isModelDownloaded(item.id);
      if (!isDownloaded) {
        missingItems.add(item);
      }
    }
    return missingItems;
  }

  Future<void> checkAndDownloadModels({
    List<AvatarItem>? items,
    required void Function(double progress) onProgress,
  }) async {
    try {
      final missingItems = await getMissingModels(items: items);
      final dir = await getApplicationDocumentsDirectory();

      if (missingItems.isEmpty) {
        await updateEquippedMergedModelLocally();
        onProgress(1.0);
        return;
      }

      final existingStored = await _localStorageService.getAvatarItemModels();
      final List<AvatarItemModel> updatedStored = List.from(existingStored);

      double completedCount = 0;
      for (int i = 0; i < missingItems.length; i++) {
        final item = missingItems[i];
        final fileName = '${item.name}.glb';
        final filePath = '${dir.path}/$fileName';
        final file = File(filePath);

        http.Request request;
        http.StreamedResponse response;

        try {
          request = http.Request('GET', Uri.parse(item.url));
          response = await http.Client().send(request);

        } catch (e) {
          debugPrint('AvatarItemRepository: Error checking/downloading models: $e');
          continue;
        }


        if (response.statusCode == 200) {
          final contentLength = response.contentLength ?? 0;
          int received = 0;
          final sink = file.openWrite();

          await response.stream.forEach((chunk) {
            received += chunk.length;
            sink.add(chunk);
            if (contentLength > 0) {
              final itemProgress = received / contentLength;
              final totalProgress = (completedCount + itemProgress) / missingItems.length;
              onProgress(totalProgress.clamp(0.0, 1.0));
            }
          });

          await sink.close();

          updatedStored.removeWhere((m) => m.id == item.id);
          updatedStored.add(AvatarItemModel(id: item.id, filePath: filePath));
        }

        completedCount += 1.0;
        onProgress((completedCount / missingItems.length).clamp(0.0, 1.0));
      }

      await _localStorageService.saveAvatarItemModels(updatedStored);
      await updateEquippedMergedModelLocally();
      onProgress(1.0);
    } catch (e) {
      debugPrint('AvatarItemRepository: Error checking/downloading models: $e');
    }
  }

  Future<void> updateEquippedMergedModelLocally({UserAvatar? avatar}) async {
    try {
      final userAvatar = avatar ?? AuthRepository.instance.currentUser?.avatar;
      final equippedPaths = await getEquippedModelPaths(avatar: userAvatar);
      final userColorInt = userAvatar?.color;
      final baseColor = userColorInt != null ? Color(userColorInt) : null;
      await saveMergedModelLocally(equippedPaths, baseColor: baseColor);
    } catch (e) {
      debugPrint('AvatarItemRepository: Error updating equipped merged model locally: $e');
    }
  }

  Future<List<AvatarItemModel>> getStoredItemModels() async {
    return await _localStorageService.getAvatarItemModels();
  }

  Future<String?> getStoredModelPath(int modelId) async {
    final models = await _localStorageService.getAvatarItemModels();
    for (final element in models) {
      if (element.id == modelId) return element.filePath;
    }
    return null;
  }

  Future<String> getApplicationDocDirectory() async {
    return await getApplicationDocumentsDirectory().then((dir) => dir.path);
  }

  Future<void> saveMergedModelLocally(List<String> equippedModelPaths, {Color? baseColor}) async {
    await _localStorageService.saveMergedModelLocally(equippedModelPaths, baseColor: baseColor);
  }

  Future<void> clearModelsCache() async {
    await _localStorageService.saveAvatarItemModels([]);
    
    try {
      final dir = await getApplicationDocumentsDirectory();
      final files = dir.listSync();
      for (final file in files) {
        if (file is File && file.path.endsWith('.glb')) {
          await file.delete();
        }
      }
    } catch (e) {
      debugPrint('AvatarItemRepository: Error clearing model cache files: $e');
    }
  }
}

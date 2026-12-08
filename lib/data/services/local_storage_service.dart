import 'dart:convert';
import 'dart:io';
import 'package:colonia_front_app/config/game_config.dart';
import 'package:colonia_front_app/domain/models/avatar_item.dart';
import 'package:colonia_front_app/utils/glb_merger.dart';
import 'package:flutter/foundation.dart';
import 'package:colonia_front_app/domain/models/boost.dart';
import 'package:colonia_front_app/domain/models/session/pending_activity_impact.dart';
import 'package:colonia_front_app/domain/models/boost_inventory.dart';
import 'package:colonia_front_app/domain/models/notification.dart' as model;
import 'package:colonia_front_app/domain/models/territory.dart';
import 'package:colonia_front_app/domain/models/user.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';

class LocalStorageService {
  final FlutterSecureStorage _secureStorage;

  static const String _accessTokenKey = 'colonia_jwt_access_token';
  static const String _refreshTokenKey = 'colonia_jwt_refresh_token';
  static const String _userKey = 'colonia_user_data';
  static const String _activityKey = 'colonia_pending_activity_data';
  static const String _inventoryKey = 'colonia_inventory_data';
  static const String _availableBoostsKey = 'colonia_available_boosts_data';
  static const String _avatarItemsKey = 'colonia_avatar_items_data';
  //static const String _avatarModelKey = 'colonia_avatar_model_data';
  static const String _mapTerritoriesKey = 'colonia_map_territories_data';
  static const String _notificationsKey = 'colonia_notifications_data';
  static const String _languageCodeKey = 'colonia_language_code';
  static const String _hasSeenTutorialKey = 'colonia_has_seen_tutorial';

  static const String _mergedModelFileName = 'user_avatar_puck.glb';
  static const String _mergedModelPathKey = 'colonia_merged_model_path';


  LocalStorageService({FlutterSecureStorage? secureStorage})
      : _secureStorage = secureStorage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(),
              iOptions: IOSOptions(),
            );

  Future<User?> get user async {
    final userJson = await _secureStorage.read(key: _userKey);
    if (userJson != null) {
      try {
        return User.fromJson(jsonDecode(userJson));
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  Future<String?> get authToken async {
    return await _secureStorage.read(key: _accessTokenKey);
  }

  Future<String?> get refreshToken async {
    return await _secureStorage.read(key: _refreshTokenKey);
  }

  Future<String?> get languageCode async {
    return await _secureStorage.read(key: _languageCodeKey);
  }

  Future<void> saveLanguageCode(String code) async {
    await _secureStorage.write(key: _languageCodeKey, value: code);
  }

  Future<void> saveUser(User user) async {
    await _secureStorage.write(key: _userKey, value: jsonEncode(user.toJson()));
  }

  Future<void> saveAuthToken(String token) async {
    await _secureStorage.write(key: _accessTokenKey, value: token);
  }

  Future<void> saveRefreshToken(String token) async {
    await _secureStorage.write(key: _refreshTokenKey, value: token);
  }

  Future<void> clearSession() async {
    await _secureStorage.delete(key: _accessTokenKey);
    await _secureStorage.delete(key: _refreshTokenKey);
    await _secureStorage.delete(key: _userKey);
    await _secureStorage.delete(key: _activityKey);
    await _secureStorage.delete(key: _inventoryKey);
    await _secureStorage.delete(key: _mapTerritoriesKey);
    await _secureStorage.delete(key: _mergedModelPathKey);

    try {
      final appDir = await getApplicationDocumentsDirectory();
      final dir = Directory(appDir.path);
      final files = dir.listSync();
      for (final f in files) {
        if (f is File) {
          final name = f.path.split('/').last;
          if (name.startsWith('user_avatar_puck') && name.endsWith('.glb')) {
            await f.delete();
          }
        }
      }
    } catch (e) {
      debugPrint('LocalStorageService: Error deleting merged model on clearSession: $e');
    }
  }

  Future<List<PendingActivityImpact>> getPendingActivityImpacts() async {
    try {
      final data = await _secureStorage.read(key: _activityKey);
      if (data == null || data.isEmpty) return [];
      final List<dynamic> decoded = jsonDecode(data);
      return decoded
          .map((e) => PendingActivityImpact.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } catch (e) {
      debugPrint('LocalStorageService: Error reading pending impacts: $e');
      return [];
    }
  }

  Future<void> savePendingActivityImpacts(List<PendingActivityImpact> impacts) async {
    await _secureStorage.write(key: _activityKey, value: jsonEncode(impacts.map((e) => e.toJson()).toList()));
  }

  Future<List<Boost>> getAvailableBoosts() async {
    final data = await _secureStorage.read(key: _availableBoostsKey);
    if (data == null) return [];
    final List<dynamic> decoded = jsonDecode(data);
    return decoded.map((e) => Boost.fromJson(e)).toList();
  }

  Future<List<BoostInventory>> getInventory() async {
    final data = await _secureStorage.read(key: _inventoryKey);
    if (data == null) return [];
    final List<dynamic> decoded = jsonDecode(data);
    return decoded.map((e) => BoostInventory.fromJson(e)).toList();
  }

  Future<void> saveAvailableBoosts(List<Boost> boosts) async {
    await _secureStorage.write(key: _availableBoostsKey, value: jsonEncode(boosts.map((e) => e.toJson()).toList()));
  }

  Future<void> saveInventory(List<BoostInventory> boostInventory) async {
    await _secureStorage.write(key: _inventoryKey, value: jsonEncode(boostInventory.map((e) => e.toJson()).toList()));
  }


  Future<List<AvatarItemModel>> getAvatarItemModels() async {
    final data = await _secureStorage.read(key: _avatarItemsKey);
    if (data == null) return [];
    final List<dynamic> decoded = jsonDecode(data);
    return decoded.map((e) => AvatarItemModel.fromJson(e)).toList();
  }

  Future<void> saveAvatarItemModels(List<AvatarItemModel> avatarItemModels) async {
    await _secureStorage.write(key: _avatarItemsKey, value: jsonEncode(avatarItemModels.map((e) => e.toJson()).toList()));
  }

  Future<void> saveMergedModelLocally(List<String> equippedModelPaths, {Color? baseColor}) async {
    final glbBytesList = <Uint8List>[];

    final baseByteData = await rootBundle.load(GameConfig.baseModelPath);
    glbBytesList.add(baseByteData.buffer.asUint8List());

    for (final itemPath in equippedModelPaths) {
      final cleanPath = itemPath.startsWith('file://') ? itemPath.replaceFirst('file://', '') : itemPath;
      final file = File(cleanPath);
      if (await file.exists()) {
        glbBytesList.add(await file.readAsBytes());
      }
    }
    final appDir = await getApplicationDocumentsDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final newFileName = 'user_avatar_puck_$timestamp.glb';
    final mergedPuckPath = '${appDir.path}/$newFileName';

    List<double>? baseColorFactor;
    if (baseColor != null) {
      baseColorFactor = [baseColor.r, baseColor.g, baseColor.b, 1.0];
    }

    await GlbMerger.mergeGlbFiles(
      glbBytesList: glbBytesList,
      outputPath: mergedPuckPath,
      baseColorFactor: baseColorFactor,
    );

    await _secureStorage.write(key: _mergedModelPathKey, value: mergedPuckPath);

    try {
      final dir = Directory(appDir.path);
      final files = dir.listSync();
      for (final f in files) {
        if (f is File) {
          final name = f.path.split('/').last;
          if (name.startsWith('user_avatar_puck') && name.endsWith('.glb') && f.path != mergedPuckPath) {
            await f.delete();
          }
        }
      }
    } catch (e) {
      debugPrint('LocalStorageService: Error cleaning up old puck files: $e');
    }
  }

  Future<String?> getMergedModelPathOrDefault() async {
    try {
      final savedPath = await _secureStorage.read(key: _mergedModelPathKey);
      if (savedPath != null && savedPath.isNotEmpty) {
        final puckFile = File(savedPath);
        if (await puckFile.exists()) {
          return 'file://${puckFile.path}';
        }
      }

      final savedUser = await user;
      final colorInt = savedUser?.avatar?.color;
      final color = colorInt != null ? Color(colorInt) : null;
      await saveMergedModelLocally([], baseColor: color);

      final newSavedPath = await _secureStorage.read(key: _mergedModelPathKey);
      if (newSavedPath != null && newSavedPath.isNotEmpty) {
        final puckFile = File(newSavedPath);
        if (await puckFile.exists()) {
          return 'file://${puckFile.path}';
        }
      }
    } catch (e) {
      debugPrint('LocalStorageService: Failed getting or generating puck model: $e');
    }

    return 'asset://${GameConfig.baseModelPath}';
  }

  Future<List<Territory>> getMapTerritories() async {
    try {
      final data = await _secureStorage.read(key: _mapTerritoriesKey);
      if (data == null || data.isEmpty) return [];
      final List<dynamic> decoded = jsonDecode(data);
      return decoded
          .map((e) => Territory.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } catch (e) {
      debugPrint('LocalStorageService: Error reading map territories: $e');
      return [];
    }
  }

  Future<void> saveMapTerritories(List<Territory> territories) async {
    try {
      await _secureStorage.write(
        key: _mapTerritoriesKey,
        value: jsonEncode(territories.map((t) => t.toJson()).toList()),
      );
    } catch (e) {
      debugPrint('LocalStorageService: Error saving map territories: $e');
    }
  }

  Future<List<model.Notification>> getNotifications() async {
    try {
      final data = await _secureStorage.read(key: _notificationsKey);
      if (data == null || data.isEmpty) return [];
      final List<dynamic> decoded = jsonDecode(data);
      return decoded
          .map((e) => model.Notification.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } catch (e) {
      debugPrint('LocalStorageService: Error reading notifications: $e');
      return [];
    }
  }

  Future<void> saveNotifications(List<model.Notification> notifications) async {
    try {
      await _secureStorage.write(
        key: _notificationsKey,
        value: jsonEncode(notifications.map((n) => n.toJson()).toList()),
      );
    } catch (e) {
      debugPrint('LocalStorageService: Error saving notifications: $e');
    }
  }
  Future<bool> hasAvatarModels() async {
    final models = await getAvatarItemModels();
    return models.isNotEmpty;
  }

  Future<bool> hasSeenTutorial() async {
    final value = await _secureStorage.read(key: _hasSeenTutorialKey);
    return value == 'true';
  }

  Future<void> saveHasSeenTutorial(bool value) async {
    await _secureStorage.write(key: _hasSeenTutorialKey, value: value.toString());
  }
}

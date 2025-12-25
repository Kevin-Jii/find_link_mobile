# Design Document

## Overview

本设计文档描述 GeoLink 好友位置共享功能的技术实现方案。应用采用 Flutter 框架，使用 Riverpod 进行状态管理，GoRouter 处理路由导航，Freezed 生成不可变数据类。UI 采用深色主题设计，提供现代化的用户体验。

## Architecture

应用采用分层架构，遵循 Clean Architecture 原则：

```
┌─────────────────────────────────────────────────────────┐
│                    Presentation Layer                    │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────┐  │
│  │   Screens   │  │  Widgets    │  │   Controllers   │  │
│  └─────────────┘  └─────────────┘  └─────────────────┘  │
├─────────────────────────────────────────────────────────┤
│                      Domain Layer                        │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────┐  │
│  │  Entities   │  │ Repositories│  │   Use Cases     │  │
│  │             │  │ (Interfaces)│  │                 │  │
│  └─────────────┘  └─────────────┘  └─────────────────┘  │
├─────────────────────────────────────────────────────────┤
│                       Data Layer                         │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────┐  │
│  │Data Sources │  │ Repositories│  │     Models      │  │
│  │  (Remote)   │  │   (Impl)    │  │                 │  │
│  └─────────────┘  └─────────────┘  └─────────────────┘  │
└─────────────────────────────────────────────────────────┘
```

### 导航架构

```mermaid
graph TD
    A[MainShell] --> B[BottomNavigationBar]
    B --> C[MapScreen]
    B --> D[NetworkScreen]
    B --> E[FriendsScreen]
    B --> F[ProfileScreen]
    
    C --> G[LocationCard]
    C --> H[SearchBar]
    
    D --> I[DevicesList]
    D --> J[FriendsList]
    D --> K[AddConnectionScreen]
    
    K --> L[DeviceBindingScreen]
    K --> M[RadarScanScreen]
    
    I --> N[DeviceDetailScreen]
    J --> O[FriendDetailScreen]
    
    F --> P[SettingsScreen]
```

## Components and Interfaces

### 1. 主框架组件 (MainShell)

```dart
/// 主框架 Shell，包含底部导航栏
class MainShell extends ConsumerWidget {
  final Widget child;
  final int currentIndex;
}

/// 底部导航项
enum MainTab { map, devices, friends, me }
```

### 2. 地图页面组件

```dart
/// 实时地图页面
class MapScreen extends ConsumerWidget {
  // 显示所有好友和设备的位置标记
  // 支持搜索、定位、导航功能
}

/// 位置信息卡片
class LocationCard extends StatelessWidget {
  final FriendLocation location;
  final VoidCallback onNavigate;
  final VoidCallback onHistory;
}

/// 地图搜索栏
class MapSearchBar extends StatelessWidget {
  final ValueChanged<String> onSearch;
  final VoidCallback onSettingsTap;
}
```

### 3. 网络列表组件

```dart
/// 设备/好友列表页面
class NetworkScreen extends ConsumerWidget {
  // 分段控制切换 Devices/Friends
}

/// 设备列表项
class DeviceListTile extends StatelessWidget {
  final Device device;
  final VoidCallback onTap;
}

/// 好友列表项
class FriendListTile extends StatelessWidget {
  final Friend friend;
  final VoidCallback onTap;
}
```

### 4. 详情页面组件

```dart
/// 好友详情页面
class FriendDetailScreen extends ConsumerWidget {
  final String friendId;
}

/// 设备详情页面
class DeviceDetailScreen extends ConsumerWidget {
  final String deviceId;
}

/// 操作按钮组
class ActionButtonGroup extends StatelessWidget {
  final VoidCallback onNavigate;
  final VoidCallback onPlaySound;
  final VoidCallback onNotify;
  final VoidCallback onCall;
}
```

### 5. 添加连接组件

```dart
/// 添加连接页面
class AddConnectionScreen extends StatefulWidget {
  // 添加设备或好友
}

/// 雷达扫描页面
class RadarScanScreen extends ConsumerWidget {
  // 动画雷达扫描界面
}

/// 设备绑定页面
class DeviceBindingScreen extends ConsumerWidget {
  final String deviceId;
}
```

### 6. 设置页面组件

```dart
/// 设置页面
class SettingsScreen extends ConsumerWidget {
  // 用户设置管理
}

/// 设置分组
class SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;
}

/// 设置项
class SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
}
```

## Data Models

### Friend 实体

```dart
@freezed
class Friend with _$Friend {
  const factory Friend({
    required String id,
    required String name,
    String? avatarUrl,
    required FriendLocation? currentLocation,
    required DateTime? lastUpdateTime,
    required SharingStatus sharingStatus,
  }) = _Friend;

  factory Friend.fromJson(Map<String, dynamic> json) => _$FriendFromJson(json);
}

enum SharingStatus { active, paused, pending }
```

### Device 实体

```dart
@freezed
class Device with _$Device {
  const factory Device({
    required String id,
    required String name,
    required DeviceType type,
    required DeviceLocation? currentLocation,
    required int? batteryLevel,
    required DateTime? lastUpdateTime,
    required ConnectionStatus connectionStatus,
  }) = _Device;

  factory Device.fromJson(Map<String, dynamic> json) => _$DeviceFromJson(json);
}

enum DeviceType { phone, tablet, laptop, watch, tracker }
enum ConnectionStatus { online, offline, unknown }
```

### FriendLocation 实体

```dart
@freezed
class FriendLocation with _$FriendLocation {
  const factory FriendLocation({
    required double latitude,
    required double longitude,
    String? address,
    String? addressDetail,
    required DateTime timestamp,
    double? accuracy,
    double? speed,
    int? batteryLevel,
  }) = _FriendLocation;

  factory FriendLocation.fromJson(Map<String, dynamic> json) =>
      _$FriendLocationFromJson(json);
}
```

### DeviceLocation 实体

```dart
@freezed
class DeviceLocation with _$DeviceLocation {
  const factory DeviceLocation({
    required double latitude,
    required double longitude,
    String? address,
    required DateTime timestamp,
    double? accuracy,
  }) = _DeviceLocation;

  factory DeviceLocation.fromJson(Map<String, dynamic> json) =>
      _$DeviceLocationFromJson(json);
}
```

### UserSettings 实体

```dart
@freezed
class UserSettings with _$UserSettings {
  const factory UserSettings({
    required bool shareMyLocation,
    required ShareWith shareWith,
    required bool ghostMode,
    required bool smartAlerts,
    required bool sosAlerts,
    required MapStyle mapStyle,
    required DistanceUnit distanceUnit,
  }) = _UserSettings;

  factory UserSettings.fromJson(Map<String, dynamic> json) =>
      _$UserSettingsFromJson(json);
}

enum ShareWith { everyone, friendsOnly, nobody }
enum MapStyle { standard, satellite, terrain }
enum DistanceUnit { kilometers, miles }
```



## Correctness Properties

*A property is a characteristic or behavior that should hold true across all valid executions of a system-essentially, a formal statement about what the system should do. Properties serve as the bridge between human-readable specifications and machine-verifiable correctness guarantees.*

### Property 1: Navigation Tab Selection Consistency

*For any* navigation tab index and any sequence of tab selections, the currently displayed screen SHALL always correspond to the selected tab index, and the selected tab SHALL be visually highlighted.

**Validates: Requirements 1.2**

### Property 2: Bottom Navigation Visibility

*For any* main section screen (Map, Devices, Friends, Me), the Bottom_Navigation component SHALL remain visible and functional at the bottom of the screen.

**Validates: Requirements 1.3**

### Property 3: Map Markers Correspond to Data

*For any* list of friends and devices with location data, the map SHALL display exactly one marker for each entity that has a valid location, and no markers for entities without location data.

**Validates: Requirements 2.1**

### Property 4: Search Filter Correctness

*For any* search query string and any list of friends/devices, the filtered results SHALL contain only items whose name contains the search query (case-insensitive), and SHALL contain all items that match.

**Validates: Requirements 2.3, 3.4**

### Property 5: Device List Item Completeness

*For any* Device entity with all fields populated, the rendered DeviceListTile SHALL display the device name, status indicator, location description, battery level, and last update time.

**Validates: Requirements 3.2**

### Property 6: Friend List Item Completeness

*For any* Friend entity with all fields populated, the rendered FriendListTile SHALL display the friend's avatar (or placeholder), name, current location description, and last update time.

**Validates: Requirements 3.3**

### Property 7: Detail Page Data Display

*For any* Friend or Device entity, the detail page SHALL display all required status information including current address, battery level (if available), and movement speed (if available).

**Validates: Requirements 4.1, 4.4**

### Property 8: Settings Toggle State Persistence

*For any* toggle setting (Share My Location, Smart Alerts, SOS Alerts), toggling the switch SHALL update the corresponding setting value, and the UI SHALL reflect the new state.

**Validates: Requirements 7.6**

### Property 9: Theme Consistency

*For any* screen in the application, the background color SHALL be the dark theme color (#0D1B2A or #1B2838), interactive elements SHALL use the primary blue (#2196F3), and status indicators SHALL use appropriate semantic colors (green for active, etc.).

**Validates: Requirements 8.1, 8.2, 8.3, 8.4**

### Property 10: Entity JSON Serialization Round-Trip

*For any* valid Friend, Device, FriendLocation, DeviceLocation, or UserSettings entity, serializing to JSON and then deserializing back SHALL produce an entity equivalent to the original.

**Validates: Requirements 9.4, 9.5**

## Error Handling

### Network Errors

- 当网络请求失败时，显示友好的错误提示，并提供重试选项
- 使用 `AsyncValue` 处理加载、成功、错误状态
- 实现指数退避重试机制

### Location Errors

- 当位置权限被拒绝时，显示权限请求对话框
- 当 GPS 不可用时，显示最后已知位置并标注时间
- 处理位置精度不足的情况

### Data Validation

- 验证所有用户输入（设备ID格式、搜索查询等）
- 处理空数据状态，显示适当的空状态 UI
- 处理数据解析错误，记录日志并显示降级 UI

## Testing Strategy

### 单元测试

使用 `flutter_test` 进行单元测试：

- 测试数据模型的创建和验证
- 测试 JSON 序列化/反序列化
- 测试搜索过滤逻辑
- 测试状态管理逻辑

### 属性测试

使用 `glados` 库进行属性测试（Property-Based Testing）：

- 每个属性测试运行至少 100 次迭代
- 测试文件使用注释标注对应的正确性属性：`// **Feature: friend-location-sharing, Property {number}: {property_text}**`

属性测试覆盖：
1. JSON 序列化往返测试（Property 10）
2. 搜索过滤正确性测试（Property 4）
3. 列表项数据完整性测试（Property 5, 6）

### Widget 测试

使用 `flutter_test` 进行 Widget 测试：

- 测试底部导航栏切换
- 测试列表项渲染
- 测试设置页面交互
- 测试主题一致性

### 集成测试

- 测试完整的导航流程
- 测试数据加载和显示流程

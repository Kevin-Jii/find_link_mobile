# Implementation Plan

- [x] 1. 创建数据模型和实体



  - [x] 1.1 创建 Friend 实体和枚举类型




    - 在 `lib/src/features/friends/domain/entities/` 创建 `friend.dart`
    - 包含 id, name, avatarUrl, currentLocation, lastUpdateTime, sharingStatus 字段
    - 使用 Freezed 生成不可变类和 JSON 序列化
    - _Requirements: 9.1_
  - [x] 1.2 创建 Device 实体和枚举类型


    - 在 `lib/src/features/devices/domain/entities/` 创建 `device.dart`
    - 包含 id, name, type, currentLocation, batteryLevel, lastUpdateTime, connectionStatus 字段
    - _Requirements: 9.2_

  - [x] 1.3 创建 FriendLocation 和 DeviceLocation 实体

    - 在 `lib/src/features/location/domain/entities/` 创建 `friend_location.dart` 和 `device_location.dart`
    - _Requirements: 9.3_
  - [x] 1.4 创建 UserSettings 实体


    - 在 `lib/src/features/settings/domain/entities/` 创建 `user_settings.dart`
    - 包含位置共享、通知、地图偏好设置
    - _Requirements: 7.2, 7.3, 7.4_
  - [x] 1.5 编写实体 JSON 序列化往返属性测试


    - **Property 10: Entity JSON Serialization Round-Trip**
    - **Validates: Requirements 9.4, 9.5**
  - [x] 1.6 运行 build_runner 生成代码


    - 执行 `flutter pub run build_runner build --delete-conflicting-outputs`

- [x] 2. 更新主题和颜色常量




  - [x] 2.1 更新 AppColors 添加深色主题颜色


    - 确保包含 backgroundDark (#0D1B2A), surfaceDark (#1B2838), primary (#2196F3)
    - 添加状态颜色：online (#4CAF50), offline, warning
    - _Requirements: 8.1, 8.2, 8.3_
  - [x] 2.2 创建 AppTheme 类配置深色主题


    - 在 `lib/src/constants/` 创建 `app_theme.dart`
    - 配置 ThemeData 使用深色配色方案
    - _Requirements: 8.1, 8.4_
  - [x] 2.3 更新 GeoLinkApp 使用新主题


    - 修改 `lib/src/app.dart` 应用深色主题
    - _Requirements: 8.1_

- [x] 3. 创建通用 UI 组件




  - [x] 3.1 创建 SegmentedControl 组件


    - 在 `lib/src/common_widgets/` 创建 `segmented_control.dart`
    - 支持两个选项切换（Devices/Friends, Add Device/Add Friend）
    - _Requirements: 3.1, 5.1_
  - [x] 3.2 创建 StatusIndicator 组件


    - 显示在线/离线/未知状态的圆点指示器
    - _Requirements: 3.2, 8.3_
  - [x] 3.3 创建 SearchBar 组件


    - 在 `lib/src/common_widgets/` 创建 `app_search_bar.dart`
    - 支持搜索输入和清除功能
    - _Requirements: 2.3, 3.4_
  - [x] 3.4 创建 ActionButton 组件


    - 圆形图标按钮，用于详情页操作
    - _Requirements: 4.3_

- [x] 4. 实现底部导航主框架




  - [x] 4.1 创建 MainShell 组件


    - 在 `lib/src/features/main/` 创建 `main_shell.dart`
    - 包含 BottomNavigationBar 和 IndexedStack
    - _Requirements: 1.1, 1.3_
  - [x] 4.2 更新路由配置支持底部导航

    - 修改 `app_router.dart` 使用 ShellRoute
    - 添加 Map, Devices, Friends, Me 四个路由
    - _Requirements: 1.1, 1.2_
  - [x] 4.3 编写底部导航属性测试


    - **Property 1: Navigation Tab Selection Consistency**
    - **Property 2: Bottom Navigation Visibility**
    - **Validates: Requirements 1.2, 1.3**

- [x] 5. Checkpoint - 确保所有测试通过




  - Ensure all tests pass, ask the user if questions arise.

- [x] 6. 实现设备/好友列表页面




  - [x] 6.1 创建 NetworkScreen 页面


    - 在 `lib/src/features/network/presentation/widgets/` 创建 `network_screen.dart`
    - 包含 SegmentedControl 切换 Devices/Friends
    - _Requirements: 3.1_
  - [x] 6.2 创建 DeviceListTile 组件


    - 显示设备名称、状态、位置、电量、更新时间
    - _Requirements: 3.2_
  - [x] 6.3 创建 FriendListTile 组件


    - 显示好友头像、名称、位置、更新时间
    - _Requirements: 3.3_

  - [x] 6.4 实现列表搜索过滤功能

    - 创建 NetworkController 管理搜索状态
    - _Requirements: 3.4_
  - [x] 6.5 编写搜索过滤属性测试


    - **Property 4: Search Filter Correctness**
    - **Validates: Requirements 2.3, 3.4**
  - [x] 6.6 编写列表项完整性属性测试


    - **Property 5: Device List Item Completeness**
    - **Property 6: Friend List Item Completeness**
    - **Validates: Requirements 3.2, 3.3**

- [x] 7. 实现实时地图页面




  - [x] 7.1 创建 MapScreen 页面


    - 在 `lib/src/features/map/presentation/widgets/` 创建 `map_screen.dart`
    - 集成 Google Maps Flutter
    - _Requirements: 2.1_

  - [x] 7.2 创建 MapSearchBar 组件


    - 顶部搜索栏，包含设置按钮
    - _Requirements: 2.3, 2.4_

  - [x] 7.3 创建 LocationCard 组件

    - 底部位置信息卡片，显示好友/设备信息
    - 包含 History 和 Navigate 按钮
    - _Requirements: 2.2, 2.6, 2.7_
  - [x] 7.4 实现地图标记显示


    - 为每个好友/设备创建自定义标记
    - _Requirements: 2.1_
  - [x] 7.5 实现定位按钮功能


    - 点击定位到用户当前位置
    - _Requirements: 2.5_
  - [x] 7.6 编写地图标记属性测试


    - **Property 3: Map Markers Correspond to Data**
    - **Validates: Requirements 2.1**

- [ ] 8. 实现好友/设备详情页面
  - [ ] 8.1 创建 FriendDetailScreen 页面
    - 在 `lib/src/features/friends/presentation/widgets/` 创建 `friend_detail_screen.dart`
    - 显示头像、名称、更新时间、地图预览
    - _Requirements: 4.1, 4.2_
  - [ ] 8.2 创建 ActionButtonGroup 组件
    - Navigate, Play Sound, Notify, Call 四个操作按钮
    - _Requirements: 4.3_
  - [ ] 8.3 创建 DeviceStatusSection 组件
    - 显示当前地址、电量、移动速度
    - _Requirements: 4.4_
  - [ ] 8.4 实现导航功能
    - 调用外部地图应用进行导航
    - _Requirements: 4.5_
  - [ ] 8.5 编写详情页数据显示属性测试
    - **Property 7: Detail Page Data Display**
    - **Validates: Requirements 4.1, 4.4**

- [ ] 9. Checkpoint - 确保所有测试通过
  - Ensure all tests pass, ask the user if questions arise.

- [ ] 10. 实现添加连接页面
  - [ ] 10.1 创建 AddConnectionScreen 页面
    - 在 `lib/src/features/connection/presentation/widgets/` 创建 `add_connection_screen.dart`
    - 包含 Add Device / Add Friend 切换
    - _Requirements: 5.1_
  - [ ] 10.2 实现添加设备模式
    - 设备ID输入框、QR扫描按钮、附近设备列表
    - _Requirements: 5.2, 5.3, 5.4_
  - [ ] 10.3 实现添加好友模式
    - 用户名/手机号输入、QR码选项
    - _Requirements: 5.5, 5.6_

- [ ] 11. 实现雷达扫描页面
  - [ ] 11.1 创建 RadarScanScreen 页面
    - 在 `lib/src/features/connection/presentation/widgets/` 创建 `radar_scan_screen.dart`
    - _Requirements: 6.1_
  - [ ] 11.2 创建雷达动画组件
    - 使用 CustomPainter 绘制雷达扫描动画
    - _Requirements: 6.1_
  - [ ] 11.3 创建发现设备卡片组件
    - 显示设备名称、信号强度、连接按钮
    - _Requirements: 6.2, 6.3_

- [ ] 12. 实现设置页面
  - [ ] 12.1 创建 SettingsScreen 页面
    - 在 `lib/src/features/settings/presentation/widgets/` 创建 `settings_screen.dart`
    - _Requirements: 7.1_
  - [ ] 12.2 创建 ProfileSection 组件
    - 显示用户头像、名称、账户信息
    - _Requirements: 7.1_
  - [ ] 12.3 创建 SettingsSection 和 SettingsTile 组件
    - 可复用的设置分组和设置项组件
    - _Requirements: 7.2, 7.3, 7.4, 7.5_
  - [ ] 12.4 实现位置共享设置
    - Share My Location 开关、Share With 选择器、Ghost Mode
    - _Requirements: 7.2, 7.6_
  - [ ] 12.5 实现通知设置
    - Smart Alerts、SOS Alerts 开关
    - _Requirements: 7.3_
  - [ ] 12.6 实现地图偏好设置
    - Map Style、Distance Units 选择器
    - _Requirements: 7.4_
  - [ ] 12.7 实现登出功能
    - 调用 AuthController 登出并导航到登录页
    - _Requirements: 7.7_
  - [ ] 12.8 编写设置开关状态属性测试
    - **Property 8: Settings Toggle State Persistence**
    - **Validates: Requirements 7.6**

- [ ] 13. 创建 Mock 数据提供者
  - [ ] 13.1 创建 MockFriendsProvider
    - 提供模拟好友数据用于 UI 开发
    - _Requirements: 9.1_
  - [ ] 13.2 创建 MockDevicesProvider
    - 提供模拟设备数据用于 UI 开发
    - _Requirements: 9.2_

- [ ] 14. Final Checkpoint - 确保所有测试通过
  - Ensure all tests pass, ask the user if questions arise.

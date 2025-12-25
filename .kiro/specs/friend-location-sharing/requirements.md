# Requirements Document

## Introduction

GeoLink 是一个好友位置共享应用，允许用户实时查看好友和设备的位置。本功能规范涵盖核心页面的实现，包括实时地图、设备/好友列表、好友详情、添加连接、设置页面等。应用采用深色主题设计，提供流畅的用户体验。

## Glossary

- **GeoLink_System**: 好友位置共享应用系统
- **User**: 已登录的应用用户
- **Friend**: 与用户建立位置共享关系的其他用户
- **Device**: 用户绑定的可追踪设备（如手机、平板等）
- **Location**: 包含经纬度、时间戳、地址等信息的位置数据
- **Real-time_Map**: 显示好友和设备位置的交互式地图界面
- **Bottom_Navigation**: 应用底部的主导航栏
- **Location_Card**: 显示选中好友/设备位置信息的卡片组件
- **Ghost_Mode**: 隐藏或模糊用户位置的隐私模式

## Requirements

### Requirement 1: 底部导航与主框架

**User Story:** As a User, I want to navigate between main sections of the app using a bottom navigation bar, so that I can quickly access Map, Devices, Friends, and Profile sections.

#### Acceptance Criteria

1. WHEN the GeoLink_System starts THEN the GeoLink_System SHALL display a Bottom_Navigation with four tabs: Map, Devices, Friends, and Me
2. WHEN a User taps a navigation tab THEN the GeoLink_System SHALL switch to the corresponding section and highlight the active tab
3. WHILE a User is on any main section THEN the GeoLink_System SHALL maintain the Bottom_Navigation visible at the bottom of the screen

### Requirement 2: 实时地图页面

**User Story:** As a User, I want to view all my friends and devices on a real-time map, so that I can see everyone's location at a glance.

#### Acceptance Criteria

1. WHEN a User opens the Map tab THEN the GeoLink_System SHALL display a full-screen map with markers for all shared friends and devices
2. WHEN a User taps a location marker on the map THEN the GeoLink_System SHALL display a Location_Card at the bottom showing the friend/device name, last update time, battery level, and address
3. WHEN a User taps the search bar THEN the GeoLink_System SHALL allow searching for friends or devices by name
4. WHEN a User taps the settings icon on the map THEN the GeoLink_System SHALL navigate to the Settings page
5. WHEN a User taps the locate-me button THEN the GeoLink_System SHALL center the map on the user's current location
6. WHEN a User taps "Navigate" on the Location_Card THEN the GeoLink_System SHALL open navigation to the selected location
7. WHEN a User taps "History" on the Location_Card THEN the GeoLink_System SHALL display the location history for the selected friend/device

### Requirement 3: 设备/好友列表页面

**User Story:** As a User, I want to see a list of all my devices and friends who share their location with me, so that I can manage and access their information easily.

#### Acceptance Criteria

1. WHEN a User opens the Devices tab THEN the GeoLink_System SHALL display a segmented control to switch between "Devices" and "Friends" lists
2. WHEN viewing the Devices list THEN the GeoLink_System SHALL display each device with its name, status indicator, location description, battery level, and last update time
3. WHEN viewing the Friends list THEN the GeoLink_System SHALL display each friend with their avatar, name, current location description, and last update time
4. WHEN a User taps the search bar THEN the GeoLink_System SHALL filter the list based on the search query
5. WHEN a User taps the add button THEN the GeoLink_System SHALL navigate to the Add Connection page
6. WHEN a User taps a device or friend item THEN the GeoLink_System SHALL navigate to the detail page for that item

### Requirement 4: 好友/设备详情页面

**User Story:** As a User, I want to view detailed location information for a specific friend or device, so that I can see their exact location, status, and take actions.

#### Acceptance Criteria

1. WHEN a User opens a friend detail page THEN the GeoLink_System SHALL display the friend's avatar, name, and last update time at the top
2. WHEN viewing the detail page THEN the GeoLink_System SHALL display a map preview showing the friend's current location
3. WHEN viewing the detail page THEN the GeoLink_System SHALL display action buttons for Navigate, Play Sound, Notify, and Call
4. WHEN viewing the detail page THEN the GeoLink_System SHALL display device status including current address, battery level, and movement speed
5. WHEN a User taps the Navigate button THEN the GeoLink_System SHALL open external navigation to the friend's location
6. WHEN a User taps the back button THEN the GeoLink_System SHALL return to the previous screen

### Requirement 5: 添加连接页面

**User Story:** As a User, I want to add new devices or friends to my network, so that I can track their locations.

#### Acceptance Criteria

1. WHEN a User opens the Add Connection page THEN the GeoLink_System SHALL display a segmented control to switch between "Add Device" and "Add Friend" modes
2. WHEN in Add Device mode THEN the GeoLink_System SHALL display an input field for Device ID/Serial Number and a QR scan button
3. WHEN in Add Device mode THEN the GeoLink_System SHALL display a "Nearby Devices" section showing devices being searched
4. WHEN a User enters a valid device ID and taps "Bind Device" THEN the GeoLink_System SHALL initiate the device binding process
5. WHEN in Add Friend mode THEN the GeoLink_System SHALL display options to add friends via username, phone number, or QR code
6. WHEN a User taps the QR scan button THEN the GeoLink_System SHALL open the camera for QR code scanning

### Requirement 6: 设备绑定雷达扫描页面

**User Story:** As a User, I want to scan for nearby devices using a radar-style interface, so that I can easily discover and connect to my devices.

#### Acceptance Criteria

1. WHEN a User initiates device scanning THEN the GeoLink_System SHALL display an animated radar scanning interface
2. WHEN a device is discovered THEN the GeoLink_System SHALL display the device in a card at the bottom with device name, signal strength, and status
3. WHEN a User taps "Connect" on a discovered device THEN the GeoLink_System SHALL initiate the connection process
4. WHEN a User taps "Cancel" THEN the GeoLink_System SHALL stop scanning and return to the previous screen

### Requirement 7: 设置页面

**User Story:** As a User, I want to manage my account settings, location sharing preferences, and app configurations, so that I can customize my experience and privacy.

#### Acceptance Criteria

1. WHEN a User opens the Settings page THEN the GeoLink_System SHALL display the user's profile section with avatar, name, and account info
2. WHEN viewing Settings THEN the GeoLink_System SHALL display Location Sharing options including "Share My Location" toggle, "Share With" selector, and "Ghost Mode" option
3. WHEN viewing Settings THEN the GeoLink_System SHALL display Notification options including "Smart Alerts" and "SOS Alerts" toggles
4. WHEN viewing Settings THEN the GeoLink_System SHALL display Map Preferences including "Map Style" and "Distance Units" options
5. WHEN viewing Settings THEN the GeoLink_System SHALL display Support options including "Privacy Policy" and "Help Center" links
6. WHEN a User toggles "Share My Location" THEN the GeoLink_System SHALL enable or disable location sharing with friends
7. WHEN a User taps "Log Out" THEN the GeoLink_System SHALL sign out the user and navigate to the login screen

### Requirement 8: 深色主题与视觉设计

**User Story:** As a User, I want the app to have a consistent dark theme with modern UI elements, so that I have a comfortable viewing experience.

#### Acceptance Criteria

1. WHEN the GeoLink_System displays any screen THEN the GeoLink_System SHALL use the dark color scheme with background color #0D1B2A and surface color #1B2838
2. WHEN displaying interactive elements THEN the GeoLink_System SHALL use the primary blue color #2196F3 for buttons and highlights
3. WHEN displaying status indicators THEN the GeoLink_System SHALL use green (#4CAF50) for online/active status and appropriate colors for other states
4. WHEN displaying cards and containers THEN the GeoLink_System SHALL use rounded corners and subtle elevation for depth

### Requirement 9: 位置数据模型

**User Story:** As a developer, I want well-defined data models for friends, devices, and locations, so that the app can properly manage and display location data.

#### Acceptance Criteria

1. WHEN the GeoLink_System stores a Friend entity THEN the GeoLink_System SHALL include id, name, avatar URL, current location, last update time, and sharing status
2. WHEN the GeoLink_System stores a Device entity THEN the GeoLink_System SHALL include id, name, type, current location, battery level, last update time, and connection status
3. WHEN the GeoLink_System stores a Location entity THEN the GeoLink_System SHALL include latitude, longitude, address, timestamp, accuracy, and speed
4. WHEN serializing entities to JSON THEN the GeoLink_System SHALL produce valid JSON that can be deserialized back to equivalent entities
5. WHEN deserializing entities from JSON THEN the GeoLink_System SHALL produce entities equivalent to the original data

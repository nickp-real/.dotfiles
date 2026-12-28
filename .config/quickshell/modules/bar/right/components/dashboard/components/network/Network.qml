import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Networking
import qs.modules.bar.right.components.dashboard.components

import qs.services.network
import qs.components

import "root:config.js" as Config

DashboardSection {
    id: root
    title: "Network"
    icon.source: "network-wireless-signal-excellent"
    titleRowContent: Row {
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: Config.padding

        RescanButton {
            enabled: !WifiService.scanning
            onClicked: WifiService.rescanWifi(true)
            scanning: WifiService.scanning
            visible: WifiService.enabled
            anchors.verticalCenter: parent.verticalCenter
        }

        AppSwitch {
            checked: WifiService.enabled
            onClicked: WifiService.toggleWifiEnabled()
        }
    }

    property var sortedNetworks: []
    readonly property bool isWifi: NetworkDeviceService.count > 0 && NetworkDeviceService.deviceType === DeviceType.Wifi

    function refreshNetwork() {
        if (!root.isWifi || !WifiService.enabled) {
            root.sortedNetworks = [];
            return;
        }
        root.sortedNetworks = [...WifiService.sortWifiNetworks(NetworkService.getNetworks(NetworkDeviceService.current))];
    }

    Component.onCompleted: refreshNetwork()
    onIsWifiChanged: refreshNetwork()

    onVisibleChanged: {
        if (!visible)
            return;
        NetworkService.checkConnectivity();
        if (WifiService.enabled) {
            WifiService.rescanWifi(false);
            refreshNetwork();
        }
        VPNService.listVPN();
    }

    Connections {
        target: NetworkDeviceService
        function onCurrentChanged() {
            root.refreshNetwork();
        }
    }

    Connections {
        target: WifiService
        function onEnabledChanged() {
            root.refreshNetwork();
        }
        function onScanningChanged() {
            if (!WifiService.scanning)
                root.refreshNetwork();
        }
    }

    Connections {
        target: NetworkDeviceService.current?.networks
        function onValuesChanged() {
            root.refreshNetwork();
        }
    }

    ColumnLayout {
        Layout.fillWidth: true
        Layout.topMargin: Config.padding
        spacing: Config.padding

        VPN {}
        NetworkDevicePager {}

        Item {
            Layout.preferredHeight: 240
            Layout.fillWidth: true

            ListView {
                visible: root.isWifi
                model: ScriptModel {
                    values: root.sortedNetworks
                    comparisonMode: ObjectComparison.Identity
                }
                anchors.fill: parent
                spacing: Config.padding / 2
                clip: true

                ScrollBar.vertical: StyledScrollbar {}

                delegate: WifiCard {
                    required property int index
                    implicitWidth: ListView.view.width

                    onIsClickedChanged: {
                        if (!isClicked)
                            return;
                        ListView.view.positionViewAtIndex(index, ListView.Contain);
                    }
                }
            }

            WiredNetworkCard {
                visible: !root.isWifi
                anchors {
                    top: parent.top
                    left: parent.left
                    right: parent.right
                }
                device: !root.isWifi ? NetworkDeviceService.current as WiredDevice : null
            }
        }
    }
}

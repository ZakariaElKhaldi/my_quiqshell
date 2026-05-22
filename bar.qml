import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower

PanelWindow {
    id: root

    // Theme
    property color colBg: "#1d2021"
    
    property color colSecondary: "#fabd2f"
    property color colPrimary: "#d65d0e"
    property color colMuted: "#3c3836"

    property string fontFamily: "JetBrainsMono Nerd Font"
    property int fontSize: 14

    // System data

    // Processes and timers here...

    anchors.bottom: true
    anchors.left: true
    anchors.right: true
    implicitHeight: 30 
    color: root.colBg

    RowLayout {
        anchors.fill: parent
        anchors.margins: 8
        spacing: 8

        // Workspaces
        Repeater {
            model: 9
            Text {
                property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1)
                property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)
                text: index + 1
                color: isActive ? root.colSecondary : (ws ? root.colPrimary : root.colMuted)
                font { family: root.fontFamily; pixelSize: root.fontSize; bold: true }
                MouseArea {
                    anchors.fill: parent
                    onClicked: Hyprland.dispatch("workspace " + (index + 1))
                }
            }
        }

        Item { Layout.fillWidth: true }

        // Clock
        Text {
            id: clock
            color: root.colPrimary
            font { family: root.fontFamily; pixelSize: root.fontSize; bold: true }
            text: Qt.formatDateTime(new Date(), "dd, MMM dd - HH:mm")
            Timer {
                interval: 1000
                running: true
                repeat: true
                onTriggered: clock.text = Qt.formatDateTime(new Date(), "ddd, MMM dd - HH:mm")
            }
        }


        Rectangle { width: 1; height: 16; color: root.colMuted }

        // bettery
        Text {
            text: "bettery : " + Math.round(UPower.displayDevice.percentage * 100) + "%"
                color: root.colSecondary
                font { family: root.fontFamily; pixelSize: root.fontSize; bold: true }
        }
    }
}

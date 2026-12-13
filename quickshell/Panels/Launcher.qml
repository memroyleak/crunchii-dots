import ".."
import "../Helpers"
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

BottomPanel {
    id: root
    contentWidth: 600
    contentHeight: 300

    onOpenChanged: if (open) {
        search.text = "";
        search.forceActiveFocus();
    }

    IpcHandler {
        target: "launcher"
        function toggle(): void { root.open = !root.open }
        function show(): void { root.open = true }
        function hide(): void { root.open = false }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 12
        spacing: 8

        TextField {
            id: search
            Layout.fillWidth: true
            placeholderText: "Search..."
            color: Colors.accentColor
            placeholderTextColor: Colors.unfocusedColor
            leftPadding: 8
            rightPadding: 8
            font.pixelSize: 16
            font.letterSpacing: 0.5
            background: Rectangle { color: Colors.widgetBgColor; radius: 16 }

            onTextChanged: list.currentIndex = 0
            Keys.onEscapePressed: root.open = false
            Keys.onDownPressed: list.incrementCurrentIndex()
            Keys.onUpPressed: list.decrementCurrentIndex()
            Keys.onReturnPressed: list.launchCurrent()
        }

        ListView {
            id: list
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            currentIndex: 0
            highlightMoveDuration: 0

            function launchCurrent() {
                const entry = model.values[currentIndex];
                if (entry) {
                    entry.execute();
                    root.open = false;
                }
            }

            model: ScriptModel {
                values: DesktopEntries.applications.values
                    .filter(a => a.name.toLowerCase().includes(search.text.toLowerCase()))
                    .sort((a, b) => a.name.localeCompare(b.name))
            }

            delegate: Rectangle { 
                required property var modelData
                required property int index
                width: list.width
                height: 40
                radius: 6
                color: ListView.isCurrentItem ? Colors.unfocusedColor : "transparent"

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 8
                    spacing: 10

                    Image {
                        source: Quickshell.iconPath(modelData.icon, "application-x-executable")
                        Layout.preferredWidth: 24
                        Layout.preferredHeight: 24
                    }
                    CText {
                        text: modelData.name
                        font.pixelSize: 14
                        Layout.fillWidth: true
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: { list.currentIndex = index; list.launchCurrent() }
                }
            }
        }
    }
}
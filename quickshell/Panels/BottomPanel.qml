import "../Helpers"
import QtQuick
import QtQuick.Shapes
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland

PanelWindow {
    id: root

    property bool open: false
    property real contentWidth: 200
    property real contentHeight: 200

    default property alias content: frame.data

    readonly property int r: 16

    anchors.bottom: true
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "launcher"
    WlrLayershell.keyboardFocus: open ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

    implicitWidth: contentWidth + r * 2
    implicitHeight: contentHeight
    color: "transparent"

    visible: open || slider.y < slider.height

    HyprlandFocusGrab {
        windows: [root]
        active: root.open && root.visible
        onCleared: root.open = false
    }

    Item {
        id: slider
        width: root.width
        height: root.contentHeight
        y: root.open ? 0 : height

        Behavior on y {
           NumberAnimation { duration: 500; easing.type: Easing.OutExpo }
        }

        Rectangle {
            id: frame
            x: root.r
            width: root.contentWidth
            height: root.contentHeight
            color: Colors.bgColor

            topLeftRadius: 16
            topRightRadius: 16
            bottomLeftRadius: 0
            bottomRightRadius: 0
        }

        Shape {
            x: 0
            y: root.contentHeight - root.r
            width: root.r
            height: root.r
            preferredRendererType: Shape.CurveRenderer

            ShapePath {
                fillColor: Colors.bgColor
                strokeColor: "transparent"

                startX: root.r; startY: root.r
                PathLine { x: root.r; y: 0 }
                PathArc {
                    x: 0; y: root.r
                    radiusX: root.r; radiusY: root.r
                    direction: PathArc.Clockwise
                }
            }
        }

        Shape {
            x: root.contentWidth + root.r
            y: root.contentHeight - root.r
            width: root.r
            height: root.r
            preferredRendererType: Shape.CurveRenderer

            ShapePath {
                fillColor: Colors.bgColor
                strokeColor: "transparent"

                startX: 0; startY: root.r
                PathLine { x: 0; y: 0 }
                PathArc {
                    x: root.r; y: root.r
                    radiusX: root.r; radiusY: root.r
                    direction: PathArc.Counterclockwise
                }
                PathLine { x: 0; y: root.r }
            }
        }
    }
}
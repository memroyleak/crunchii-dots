import ".."
import "../Helpers"
import "../Monitors"
import QtQuick
import Quickshell
import Quickshell.Services.Mpris

Panel {
    contentWidth: 600
    contentHeight: 250

    Column {
        anchors.verticalCenter: parent.verticalCenter

        Row {
            spacing: 25
            leftPadding: 25   

            Rectangle {
                id: cover
                width: 200
                height: 200   

                Image {
                    anchors.fill: parent
                    id: coverImage
                    source: MediaMonitor.coverUrl
                }
            }

            Column {
                id: mediaInfo
                spacing: 8

                CText {
                    width: 325
                    text: MediaMonitor.track
                    font.bold: true
                    font.pixelSize: 25
                    font.letterSpacing: 1
                    elide: Text.ElideRight
                }     

                CText {
                    text: MediaMonitor.artist
                    font.pixelSize: 18
                }     

                CText {
                    width: 325
                    text: MediaMonitor.album
                    font.pixelSize: 18
                    elide: Text.ElideRight
                }

                Item {
                    id: controls
                    width: 325
                    height: 70

                    readonly property MprisPlayer player: MediaMonitor.player

                    Timer {
                        running: MediaMonitor.playing
                        interval: 500
                        repeat: true
                        onTriggered: controls.player?.positionChanged()
                    }

                    Rectangle {
                        id: seekBar
                        anchors.top: parent.top
                        width: parent.width
                        height: 4
                        radius: 2
                        color: Colors.widgetBgColor

                        Rectangle {
                            height: parent.height
                            radius: 2
                            color: Colors.accentColor
                            width: (controls.player && controls.player.length > 0)
                                   ? parent.width * Math.min(1, controls.player.position / controls.player.length)
                                   : 0
                        }

                        MouseArea {
                            anchors.fill: parent
                            anchors.topMargin: -8
                            anchors.bottomMargin: -8
                            enabled: (controls.player?.canSeek ?? false)
                                     && (controls.player?.positionSupported ?? false)
                            onClicked: mouse => {
                                controls.player.position = (mouse.x / width) * controls.player.length
                            }
                        }
                    }
                }       
            }
        }
    }
}
import QtQuick
import QGroundControl
import QGroundControl.Controls

Rectangle {
    id: root

    width: 120
    height: 40
    radius: 5

    color: "#AA202020"

    property string currentTime: ""

    function updateClock() {
        currentTime = Qt.formatDateTime(
                    new Date(),
                    "HH:mm:ss")
    }

    QGCLabel {
        anchors.centerIn: parent

        text: root.currentTime

        color: "white"
        font.pixelSize: 20
        font.bold: true
    }

    Timer {
        interval: 1000
        repeat: true
        running: true

        onTriggered: root.updateClock()
    }

    Component.onCompleted: updateClock()
}

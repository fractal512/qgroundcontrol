import QtQuick
import QtQuick.Controls

import QGroundControl
import QGroundControl.Controls
import QGroundControl.FlyView

import Custom.Widgets

Item {
    id: root

    property var parentToolInsets
    property var mapControl

    property var totalToolInsets: toolInsets

    ClockWidget {
        id: clockWidget

        anchors.top: parent.top
        anchors.right: parent.right

        anchors.topMargin: 15
        anchors.rightMargin: 15

        z: 100
    }

    QGCToolInsets {
        id: toolInsets

        leftEdgeTopInset: root.parentToolInsets.leftEdgeTopInset
        leftEdgeCenterInset: root.parentToolInsets.leftEdgeCenterInset
        leftEdgeBottomInset: root.parentToolInsets.leftEdgeBottomInset

        rightEdgeTopInset: Math.max(
            //root.parentToolInsets.rightEdgeTopInset,
            //clockWidget.visible ? clockWidget.width + 30 : 0
            clockWidget.width + 30
        )

        rightEdgeCenterInset: root.parentToolInsets.rightEdgeCenterInset
        rightEdgeBottomInset: root.parentToolInsets.rightEdgeBottomInset

        topEdgeLeftInset: root.parentToolInsets.topEdgeLeftInset
        topEdgeCenterInset: root.parentToolInsets.topEdgeCenterInset
        topEdgeRightInset: root.parentToolInsets.topEdgeRightInset

        bottomEdgeLeftInset: root.parentToolInsets.bottomEdgeLeftInset
        bottomEdgeCenterInset: root.parentToolInsets.bottomEdgeCenterInset
        bottomEdgeRightInset: root.parentToolInsets.bottomEdgeRightInset
    }
}

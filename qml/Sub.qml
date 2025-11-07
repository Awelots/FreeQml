import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    visible: true
    width: 400
    height: 300
    Component.onCompleted: {
        console.log("Load Sub Ok!")
    }
    // property var ....
    Text {
        anchors.centerIn: parent
        text: "Hello QML!"
        font.pixelSize: 24
    }
}


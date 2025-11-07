import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    visible: true
    width: 800
    height: 600
    // property var ....
    Component.onCompleted: {
        Qt.callLater(function () {
            Application.style = "Basic" // Set the overall style
        })
        console.log("Load Main Ok2!")
    }
    
    Sub{
    }
}

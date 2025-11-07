import QtQuick

Rectangle {
    id: root
    property string text: ""
    property int rowIndex: 0
    property int columnIndex: 0
    property string cellColor: "#ffffff"
    property bool showRightBorder: true
    property int fontSize: 14
    
    color: rowIndex % 2 == 0 ? "#2a2a2a" : "#333333"

    // 左侧边框
    Rectangle {
        anchors {
            top: parent.top
            bottom: parent.bottom
            left: parent.left
        }
        width: 1
        color: '#797777'
        visible: columnIndex != 0
    }

    // 顶部边框
    Rectangle {
        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
        }
        height: 1
        color: '#797777'
        visible: rowIndex != 0
    }

    // 文本内容
    Text {
        anchors {
            fill: parent
            margins: 8
        }
        text: parent.text
        color: cellColor
        font.bold: rowIndex == 0
        font.pixelSize: root.fontSize
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight // 当文本过长时，在右侧裁剪并添加省略号
        layer.enabled: true
        layer.smooth: true
    }
}

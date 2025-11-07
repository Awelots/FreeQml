import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root
    visible: true
    width: 400 // default
    height: 300 // default
    radius: 10
    clip: true
    color: "#353535"
    property string title: "固定标题栏"
    property string headerColor: "#3f3f3f"
    property string pngPath: ""
    property int titleFontSize: 18
    default property alias content: contentArea.children
    
    ColumnLayout {
        // anchors.fill: parent
        width: parent.width
        spacing: 0
        // Layout.alignment: Qt.AlignTop
        Rectangle { // header
            id: header
            Layout.preferredWidth: parent.width
            Layout.preferredHeight: 35
            topLeftRadius: 10
            topRightRadius: 10
            color: root.headerColor

            RowLayout {
                id: headerRowLayout
                height: parent.height
                spacing: 10
                Image {
                    Layout.preferredWidth:  pngPath === "" ? 0 : 22
                    Layout.preferredHeight: pngPath === "" ? 0 : 22
                    Layout.leftMargin: 10
                    source: pngPath
                    fillMode: Image.PreserveAspectFit
                    // visible: pngPath !== ""
                }
                Text {
                    verticalAlignment: Text.AlignVCenter
                    text: title
                    color: "white"
                    font.pixelSize: root.titleFontSize
                    font.bold: true
                }
            }
        }
        Rectangle { // separatorLine
            id: separatorLine
            Layout.preferredWidth: parent.width
            Layout.preferredHeight: 1
            color: '#5d5d5d'
        }
        ColumnLayout {
            id: contentArea
        }
    }

}

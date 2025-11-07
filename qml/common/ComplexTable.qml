import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ScrollView {
    id: root
    default property alias content: dataArea.children

    property real cellHeight: 40
    property int totalRows: 0
    property int totalCols: 0
    property int rowOffset: 0     // 行偏移量（第1行是标题）
    property int colOffset: 0     // 列偏移量（第1列是Group）
    property int fontSize: 12

    // headerModel: [{ text: "Col1", width: 80 }, { text: "Col2", width: 120 }, ...]
    property var headerModel: []
    property var groupModel: []

    // 根据 headerModel 计算总宽度
    readonly property real contentWidthDynamic: headerModel.reduce((acc, item) => acc + (item.width ?? 80), 0)
    contentWidth: contentWidthDynamic
    contentHeight: totalRows * cellHeight

    width: 600
    ScrollBar.horizontal.policy: ScrollBar.AlwaysOn
    clip: true

    // header
    Repeater {
        model: headerModel
        delegate: Rectangle {
            // 动态计算x偏移（前面所有列宽之和）
            x: {
                var sum = 0;
                for (var i = 0; i < index; ++i) {
                    sum += (headerModel[i].width ?? 80);
                }
                return sum;
            }
            width: modelData.width ?? 80
            height: root.cellHeight
            color: "#444444"
            topLeftRadius: index === 0 ? 5 : 0
            topRightRadius: index === totalCols - 1 ? 5 : 0

            Text {
                text: modelData.text ?? modelData
                anchors.centerIn: parent
                font.pixelSize: root.fontSize
                font.bold: true
                color: "white"
            }
        }
    }

    // group(column0)
    Repeater {
        model: groupModel
        delegate: Rectangle {
            x: 0
            y: (index + 1) * root.cellHeight
            width: (headerModel.length > 0 ? (headerModel[0].width ?? 80) : 80)
            height: root.cellHeight
            color: index % 2 === 0 ? "#2a2a2a" : "#444444"

            Text {
                text: modelData
                anchors.centerIn: parent
                font.pixelSize: root.fontSize
                color: "white"
            }
        }
    }

    // data area
    Rectangle {
        id: dataArea
        x: (headerModel.length > 0 ? (headerModel[0].width ?? 80) : 80)
        y: root.cellHeight * rowOffset
        width: root.contentWidthDynamic - x
        height: (root.totalRows - 1) * root.cellHeight
        color: "#7c7c7c"
    }
}

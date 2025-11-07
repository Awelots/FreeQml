import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

// Rectangle {
ScrollView {
    id: root
    // default property alias content: dataArea.children
    property real cellWidth: 80
    property real groupCellWidth: 100
    property real cellHeight: 40
    property int totalRows: 0
    property int totalCols: 0
    property int rowOffset: 0     // 行偏移量（第1行是标题）
    property int colOffset: 0     // 列偏移量（第1列是Group）
    property int fontSize: 12
    property var headerModel: []
    property var groupModel: []
    property var dataModel: null
    property int scrollHorizontalPos: 0
    contentWidth: root.totalCols * root.cellWidth + (groupCellWidth - cellWidth) * colOffset
    // color: "transparent"
    property string headerColor: "#444444"
    width: 600
    height: 400
    // id: scrollView
    // width: parent.width
    // height: 800
    ScrollBar.vertical.policy: ScrollBar.AlwaysOff
    ScrollBar.horizontal: ScrollBar {
        id: horizontalScrollBar
        policy: ScrollBar.AlwaysOn
        width: parent.width
        anchors.bottom: parent.top

        onPositionChanged: {
            // console.log("fffhorizontalScrollBar:", position,
            //            "horizontalScrollBar2:", position * root.contentWidth)
            root.scrollHorizontalPos = position * root.contentWidth;
        }
    }

    // Component.onCompleted: {
    //     console.log("root:");
    //     console.log("   width", this.width);
    //     console.log("   height", this.height);
    //     console.log("   cellHeight", this.cellHeight);
    //     console.log("   rowOffset", this.rowOffset);
    //     console.log("   totalRows", this.totalRows);
    // }

    // header
    Repeater {
        model: root.headerModel
        delegate: Rectangle {
            x: index < colOffset ? index * root.groupCellWidth : index * root.cellWidth + (root.groupCellWidth - root.cellWidth) * colOffset
            width: index < colOffset ? root.groupCellWidth : root.cellWidth
            height: root.cellHeight
            color: root.headerColor
            topLeftRadius: index == 0 ? 5 : 0
            topRightRadius: index == totalCols - 1 ? 5 : 0

            // border.color: "#cccccc"
            // border.width: 1
            Text {
                text: modelData
                anchors.centerIn: parent
                font.pixelSize: root.fontSize
                font.bold: true
                color: "white"
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
        }
    }

    ScrollView {
        y: root.cellHeight * root.rowOffset
        width: parent.width
        height: root.height - y
        ScrollBar.vertical: ScrollBar {
            id: verticalScrollBar2
            policy: ScrollBar.AlwaysOn
            // anchors.bottom: parent.top
            anchors.left: parent.left
            anchors.leftMargin: root.width + root.scrollHorizontalPos - width
            height: parent.height
        }

        // Component.onCompleted: {
        //     console.log("ScrollView:");
        //     console.log("   width", this.width);
        //     console.log("   height", this.height);
        // }

        ColumnLayout {
            id: columnLayout
            spacing: 0
            width: parent.width
            // Component.onCompleted: {
            //     console.log("columnLayout:", columnLayout);
            //     console.log("   width", this.width);
            //     console.log("   height", this.height);
            // }

            Rectangle {
                id: rectangle
                width: parent.width
                height: (root.totalRows - rowOffset) * root.cellHeight
                color: "transparent"
                // Component.onCompleted: {
                //     console.log("rectangle:", rectangle);
                //     console.log("   width", this.width);
                //     console.log("   height", this.height);
                // }
                // group(column0)
                Repeater {
                    model: root.groupModel
                    delegate: Rectangle {
                        x: root.scrollHorizontalPos
                        y: index * root.cellHeight
                        width: root.groupCellWidth
                        height: root.cellHeight
                        color: index % 2 == 0 ? "#2a2a2a" : "#444444"

                        // border.color: "#cccccc"
                        // border.width: 1

                        Text {
                            text: modelData
                            anchors.centerIn: parent
                            font.pixelSize: root.fontSize
                            font.bold: true
                            color: "white"
                        }
                    }
                }

                TableView {
                    id: tableView
                    x: root.groupCellWidth * root.colOffset
                    width: (root.totalCols - colOffset) * root.cellWidth
                    height: (root.totalRows - rowOffset) * root.cellHeight
                    clip: true
                    model: root.dataModel
                    interactive: false

                    // Component.onCompleted: {
                    //     console.log("tableView:", tableView);
                    //     console.log("   width", this.width);
                    //     console.log("   height", this.height);
                    //     console.log("   (root.totalRows - rowOffset) * root.cellHeight", (root.totalRows - rowOffset) * root.cellHeight);
                    // }

                    columnWidthProvider: function (column) {
                        return root.cellWidth;
                    }

                    rowHeightProvider: function (row) {
                        return root.cellHeight;
                    }

                    delegate: Rectangle {
                        id: cellDelegate
                        TableCell {
                            anchors.fill: parent
                            anchors.margins: 0
                            text: display || ""
                            fontSize: root.fontSize
                            cellColor: root.dataModel ? root.dataModel.getRowColor(row) : "white"
                            rowIndex: row + rowOffset
                            columnIndex: column + colOffset
                        }
                    }
                }
            }
        }
    }
}
// }

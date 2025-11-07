import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

Rectangle {
    id: tableContainer
    color: '#696969'
    radius: 10
    property int customMargin: 5
    property int rowOffset: 0
    property int colOffset: 0
    property var configModel: null
    property var dataModel: null
    property int cellWidth: 80
    property int cellHeight: 40
    property int customHeight: 400

    // Layout.preferredHeight: implicitHeight
    // height: implicitHeight
    // height: customHeight
    height: scrollView2.height+customMargin*2

    clip: true

    Rectangle {
        anchors.fill: parent
        anchors.margins: customMargin
        color: '#ef8d8c8c'
    }
    ScrollView {
        id: scrollView2
        // anchors.fill: parent
        anchors.margins: customMargin
        // anchors.horizontalCenter: parent.horizontalCenter
        anchors.centerIn: parent
        width: Math.min(parent.width-customMargin*2, grid.implicitWidth) // ???
        // height: Math.min(grid.implicitHeight+20, 400)
        height: customHeight

        // ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
        ScrollBar.vertical.policy: ScrollBar.AlwaysOff
        ScrollBar.horizontal: ScrollBar {
            id: horizontalScrollBar
            anchors.top: parent.bottom
            // Layout.fillWidth: true
            width: parent.width

            // policy: ScrollBar.AlwaysOn
            contentItem: Rectangle {
                id: handle
                implicitHeight: 10
                // implicitWidth: 100 // auto change by the width of background
                radius: 3
                color: '#dbdbdb'
                opacity: 0.3

                // 悬停效果
                states: [
                    State {
                        name: "hovered"
                        when: horizontalScrollBar.hovered
                        PropertyChanges {
                            target: handle
                            opacity: 1.0
                        }
                    }
                ]

                // 动画过渡
                transitions: [
                    Transition {
                        from: ""
                        to: "hovered"
                        NumberAnimation {
                            properties: "opacity"
                            duration: 200
                        }
                    },
                    Transition {
                        from: "hovered"
                        to: ""
                        NumberAnimation {
                            properties: "opacity"
                            duration: 500
                        }
                    }
                ]
            }

            background: Rectangle {
                implicitHeight: 10
                // width: parent.width // default
                // implicitWidth: 500
                // Layout.fillWidth: true
                color: "transparent"
            }
        }

        GridLayout {
            id: grid
            // anchors.fill: parent
            // anchors.margins: 10
            // anchors.horizontalCenter: parent.horizontalCenter
            property int totalRows: dataModel ? dataModel.rowCount() : 0
            property int totalCols: dataModel ? dataModel.columnCount() : 0
            columns: totalCols + colOffset
            rows: totalRows + rowOffset
            rowSpacing: 0
            columnSpacing: 0
            clip: true

            // Header and Group
            Repeater {
                model: configModel
                delegate: TableCell {
                    Layout.row: rowStart
                    Layout.rowSpan: rowSpan
                    Layout.column: columnStart
                    Layout.columnSpan: columnSpan
                    Layout.preferredWidth: cellWidth * columnSpan
                    Layout.preferredHeight: cellHeight * rowSpan
                    Layout.leftMargin: 0

                    rowIndex: rowStart
                    columnIndex: columnStart
                    cellColor: textColor
                    text: name
                }
            }

            TableView {
                id: tableView
                // anchors.fill: parent
                Layout.row: rowOffset
                Layout.column: colOffset
                Layout.rowSpan: dataModel ? dataModel.rowCount() : 0
                Layout.columnSpan: dataModel ? (dataModel.columnCount()-1) : 0
                Layout.preferredWidth: cellWidth*(dataModel.columnCount()-1)
                Layout.preferredHeight: cellHeight*(dataModel.rowCount())
                clip: true
                model: dataModel
                interactive: false
                
                columnWidthProvider: function(column) {
                    return cellWidth;
                }
                
                rowHeightProvider: function(row) {
                    return cellHeight;
                }
                
                delegate: Rectangle {
                    id: cellDelegate
                    // color: (row % 2 === 0) ? "#f0f0f0" : "#ffffff"
                    // border.color: "#dddddd"
                    // border.width: 1
                    
                    TableCell {
                        anchors.fill: parent
                        anchors.margins: 0
                        text: display || ""
                        cellColor: dataModel ? dataModel.getRowColor(row) : "white"
                        rowIndex: row+rowOffset
                        columnIndex: column+colOffset
                    }
                }
            }
        }
    }
}

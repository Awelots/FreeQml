import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import "common"

Rectangle {
    id: root
    property int customWidth: 500
    width: customWidth + 30
    height: 1000
    visible: true
    // title: "Vision"
    color: "#1e1e1e"

    onWidthChanged: {
        if (root.width !== customWidth + 30) {
            customWidth = root.width - 30;
        }
    }

    Component.onCompleted: {
        Qt.callLater(function () {
            Application.style = "Basic";
        });
        // console.log("roadDataModel", roadDataModel.rowCount());
        // console.log("objDataModel", objDataModel.rowCount());
    }

    ScrollView {
        id: scrollView1
        anchors.fill: parent
        ScrollBar.vertical.policy: ScrollBar.AlwaysOn
        // Dark gray background
        ColumnLayout {
            id: column1
            anchors.left: parent.left
            anchors.leftMargin: 15 // 这两行得一起用
            spacing: 15

            RowLayout {
                id: row1
                spacing: 15

                Rectangle {
                    id: rect1
                    Layout.alignment: Qt.AlignTop
                    // Layout.alignment: Qt.AlignRight
                    Layout.topMargin: 15
                    Layout.preferredWidth: 100
                    Layout.preferredHeight: 40
                    radius: 5
                    color: "#F97C00"
                    Text {
                        text: "Vision"
                        anchors.centerIn: parent
                        color: "black"
                        font.bold: true
                        font.pixelSize: 22
                    }
                }

                ColumnLayout {
                    id: column2
                    Layout.alignment: Qt.AlignTop
                    height: 30
                    spacing: 0
                    Layout.topMargin: 15
                    Text {
                        id: text1
                        // Layout.alignment: Qt.AlignLeft
                        text: replayDataObject.data.fileName
                        color: "white"
                        font.bold: true
                        font.pixelSize: 17
                    }

                    Text {
                        id: text2
                        color: "#9c9a9a"
                        text: replayDataObject.data.replayDetail
                        font.pixelSize: 11
                        font.bold: true
                    }
                }
            }

            InfoCard {
                id: infoCard
                Layout.preferredWidth: root.customWidth
                Layout.preferredHeight: 180
                title: "Road Info"
                pngPath: "qrc:/resources/qml/road.png"
                Rectangle {
                    //     width: infoCard.width
                    //     height: 80
                    //     color: "#353535"
                    //     radius: 10
                    //     bottomRightRadius: 10
                    //     bottomLeftRadius: 10
                    //     topRightRadius: 0
                    //     topLeftRadius: 0
                    //     Layout.leftMargin: 15
                    Text {
                        id: sppVersion
                        text: replayDataObject.data.roadInfo
                        color: "white"
                        font.pixelSize: 14
                        anchors.top: parent.top
                        anchors.topMargin: 10
                        anchors.left: parent.left
                        anchors.leftMargin: 15
                    }
                }
            }
            
            Rectangle {
                id: combinedTable
                Layout.preferredWidth: infoCard.width
                Layout.preferredHeight: 500
                color: "transparent"
                property int groupCellWidth: 120
                property int cellHeight: 40

                Repeater {
                    // group
                    model: [
                        {
                            "text": "",
                            "bgColor": "#444444",
                            "rowStart": 0,
                            "rowSpan": 1,
                            "colStart": 0,
                            "colSpan": 1
                        },
                        {
                            "text": "LANE MODEL\nHOST",
                            "bgColor": "#333333",
                            "rowStart": 1,
                            "rowSpan": 4,
                            "colStart": 0,
                            "colSpan": 1
                        },
                        {
                            "text": "LANE MODEL\nNEXT LEFT",
                            "bgColor": "#444444",
                            "rowStart": 5,
                            "rowSpan": 2,
                            "colStart": 0,
                            "colSpan": 1
                        },
                        {
                            "text": "LANE MODEL\nNEXT RIGHT",
                            "bgColor": "#333333",
                            "rowStart": 7,
                            "rowSpan": 2,
                            "colStart": 0,
                            "colSpan": 1
                        },
                        {
                            "text": "ROAD\nBORDER",
                            "bgColor": "#444444",
                            "rowStart": 9,
                            "rowSpan": 2,
                            "colStart": 0,
                            "colSpan": 1
                        },
                        {
                            "text": "HPP MODEL\nBORDER",
                            "bgColor": "#333333",
                            "rowStart": 11,
                            "rowSpan": 1,
                            "colStart": 0,
                            "colSpan": 1
                        },
                    ]
                    delegate: Rectangle {
                        x: modelData.colStart * combinedTable.groupCellWidth
                        y: modelData.rowStart * combinedTable.cellHeight
                        width: modelData.colSpan * combinedTable.groupCellWidth
                        height: modelData.rowSpan * combinedTable.cellHeight
                        color: modelData.bgColor
                        Text {
                            anchors.centerIn: parent
                            text: modelData.text
                            color: "white"
                            font.bold: true
                            font.pixelSize: 14
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }
                    }
                }

                EasyTable {
                    id: easyTable
                    x: combinedTable.groupCellWidth
                    width: infoCard.width - 120
                    height: combinedTable.cellHeight * 12
                    cellWidth: 90
                    fontSize: 12
                    totalRows: 12
                    totalCols: 12
                    rowOffset: 1
                    colOffset: 0
                    headerModel: ["HeadingPos", "A0", "A1", "A2", "A3", "Start_Range", "End_Range", "Conf", "SfConf", "Clr", "Type", "MeasuredView\nRange"]
                    dataModel: roadDataModel
                }
            }

            ColumnLayout {
                id: column4
                spacing: 0
                Text {
                    id: text6
                    Layout.preferredWidth: 500
                    Layout.preferredHeight: 20
                    Layout.alignment: Qt.AlignLeft
                    color: '#FFCF00'
                    text: replayDataObject.data.obstacleInfo
                    font.pixelSize: 14
                }
                Text {
                    id: text7
                    Layout.preferredWidth: 500
                    Layout.preferredHeight: 20
                    Layout.alignment: Qt.AlignLeft
                    color: '#C484FF'
                    text: replayDataObject.data.aebInfo
                    font.pixelSize: 14
                }
            }

            RowLayout {
                spacing: 10
                Text {
                    id: text8
                    color: "#ffffff"
                    text: qsTr("objVdcIPVList")
                    font.pixelSize: 14
                }
                Rectangle {
                    id: rect4
                    Layout.preferredWidth: text5.implicitWidth + 10
                    Layout.preferredHeight: text5.implicitHeight + 10
                    color: "#3c6140"
                    radius: 10
                    border.color: "#1dff00"
                    border.width: 3
                    Text {
                        id: text5
                        color: "#1dff00"
                        text: qsTr(replayDataObject.data.cipvLossStatus)
                        anchors.centerIn: parent
                        font.pixelSize: 14
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }

            EasyTable {
                id: easyTable2
                Layout.preferredWidth: infoCard.width
                Layout.preferredHeight: 400
                cellWidth: 60
                fontSize: 12
                totalRows: 41
                totalCols: 48
                rowOffset: 1
                colOffset: 0
                headerModel: ["ID", "Age", "Class", "Conf", "Val", "Brk", "Right", "Left", "Width", "Length", "Height", 
                    "latDist", "longDist", "latVel", "longVel", "latAcc", "longAcc", "Heading", "angSpeed", "angleMid", 
                    "angleRight", "angleLeft", "angleSide", "Category", "Status", "Orientation", "Left", "Top", "Right", 
                    "Bottom", "X", "Ytop", "Ybtm", "X", "Ytop", "Ybtm", "X", "Ytop", "Ybtm", "X", "Ytop", "Ybtm", 
                    "isCipv", "LaneAsgn", "MovementCategory", "LaneMovement", "HasCutLane", "HasCutPath"]
                dataModel: objDataModel
            }

            InfoCard {
                id: infoCard3
                title: "[ARROWS/SIGNS]  Count:"+String(replayDataObject.data.arrowSignCount)
                pngPath: ""
                Layout.preferredWidth: 360
                Layout.preferredHeight: 200

                EasyTable {
                    id: easyTable3
                    width: infoCard3.width
                    height: infoCard3.height-50
                    cellWidth: 60
                    // groupCellWidth: 50
                    fontSize: 12
                    totalRows: 11 // <---
                    totalCols: 6
                    rowOffset: 1
                    colOffset: 0
                    headerModel: ["ID", "Type", "Conf", "Long", "Lat", "CTime"]
                    dataModel: arrowSignDataModel
                }
            }

            InfoCard {
                id: infoCard4
                title: "[STOPLINES/CROSSWALKS]  Count:"+String(replayDataObject.data.stopLineCount)
                pngPath: ""
                Layout.preferredWidth: infoCard.width > 600 ? 600 : infoCard.width
                Layout.preferredHeight: 200

                EasyTable {
                    id: easyTable4
                    width: infoCard4.width
                    height: infoCard4.height-50
                    cellWidth: 60
                    // groupCellWidth: 50
                    fontSize: 12
                    totalRows: 11 // <---
                    totalCols: 10
                    rowOffset: 1
                    colOffset: 0
                    headerModel: ["ID", "Typ", "Clr", "Conf", "R", "TS", "Long", "Lat", "Azmt", "CTime"]
                    dataModel: stopLineDataModel
                }
            }

            InfoCard {
                id: infoCard5
                title: "[SIGNS]  Count:"+String(replayDataObject.data.signCount)
                pngPath: ""
                Layout.preferredWidth: infoCard.width > 1020 ? 1020 : infoCard.width
                Layout.preferredHeight: 200

                EasyTable {
                    id: easyTable5
                    width: infoCard5.width
                    height: infoCard5.height-50
                    cellWidth: 60
                    // groupCellWidth: 50
                    fontSize: 12
                    totalRows: 11 // <---
                    totalCols: 17
                    rowOffset: 1
                    colOffset: 0
                    headerModel: ["ID", "sign", "Type", "Conf\n(sign)", "Conf\n(relv)", "R", "F", "SuppleType1", "SCf1", "SuppleType2", "SCf2", "Long", "Lat", "Vert", "Dis_Road\n(Left)", "Dis_Road\n(Left)", "CTime"]
                    dataModel: signDataModel
                }
            }

            InfoCard {
                id: infoCard6
                title: "[Light Scene RFL]"
                pngPath: ""
                Layout.preferredWidth: infoCard.width > 1560 ? 1560 : infoCard.width
                Layout.preferredHeight: 400

                EasyTable {
                    id: easyTable6
                    width: infoCard6.width
                    height: infoCard6.height-50
                    cellWidth: 120
                    cellHeight: 50
                    // groupCellWidth: 50
                    fontSize: 12
                    totalRows: 11 // <---
                    totalCols: 12
                    rowOffset: 1
                    colOffset: 0
                    headerModel: ["lightSign\nID", "lightSign\nDistance", "LSRIsCluster", "lightSign\nLeftAngle", "lightSign\nRightAngle", "lightSign\nBottomAngle", "lightSign\nTopAngle", "lightSign\nGlareLevel\nMax", "lightSign\nGlareeLevel\nCurrent", "LSRAtten\nCent\nAngleH", "LSRAtten\nCent\nAngleLat", "LSRConsecutive\nDetedtion"]
                    dataModel: rflDataModel
                }
            }

            InfoCard {
                id: infoCard7
                title: "[Light Scene VCL]"
                pngPath: ""
                Layout.preferredWidth: infoCard.width > 1020 ? 1020 : infoCard.width
                Layout.preferredHeight: 400

                EasyTable {
                    id: easyTable7
                    width: infoCard7.width
                    height: infoCard7.height-50
                    cellWidth: 100
                    cellHeight: 50
                    // groupCellWidth: 50
                    fontSize: 12
                    totalRows: 11 // <---
                    totalCols: 16
                    rowOffset: 1
                    colOffset: 0
                    headerModel: ["id", "vdID", "classification", "LSVSubType", "LSVCLSubType", "LSVConfidence", "leftAngle", "rightAngle", "topAngle", "bottomAngle", "longPos", "LSVIsNew", "LSVCLDistance\nRight", "LSVCLDistance\nLeft", "LSVAngular\nVelocity\nRight", "LSVAngular\nVelocity\nLeft"]
                    dataModel: vclDataModel
                }
            }

            InfoCard {
                id: infoCard8
                title: "[Light Scene OverAll]"
                pngPath: ""
                Layout.preferredWidth: infoCard.width > 1040 ? 1040 : infoCard.width
                Layout.preferredHeight: 150

                EasyTable {
                    id: easyTable8
                    width: infoCard8.width
                    height: infoCard8.height-50
                    cellWidth: 80
                    // cellHeight: 50
                    fontSize: 12
                    totalRows: 2 // <---
                    totalCols: 12
                    rowOffset: 1
                    colOffset: 0
                    headerModel: ["ahbc\nAvailable", "numOf\nActive\nLightSpots", "numOf\nReflective\nSigns", "LSR\nRunning\nMode", "LSR\nInactive\nReason", "LSV\nRunningMode", "LSV\nInactive\nReason", "LSVHLB\nDecision", "LSVHLB\nSensitivity\nMode", "LSVHLB\nReason", "LSV\nBrightness\nScore", "LSV\nElectric\nGridFrequency"]
                    dataModel: overallDataModel
                }
            }

            Rectangle {
                Layout.preferredWidth: 50
                Layout.preferredHeight: 50
                color: "transparent"
            }
        }
    }
}

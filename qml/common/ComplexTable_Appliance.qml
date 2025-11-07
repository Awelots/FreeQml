ComplexTable {
    id: easyTable2
    anchors {
        left: parent.left
        right: parent.right
        margins: 15
    }
    width: parent.width
    height: 80
    fontSize: 10

    totalRows: 2
    totalCols: 7
    rowOffset: 1
    colOffset: 1
    // headerModel: ["", "Def_W(m)", "Min_W(m)", "Max_W(m)", "MaxCatDist(m)", "Slope_meas(cm/m)", "Slope_press(cm/m)"]
    headerModel: [
        {
            text: "Col1",
            width: 80
        },
        {
            text: "Col2",
            width: 120
        },
        {
            text: "Col3",
            width: 120
        },
        {
            text: "Col4",
            width: 120
        },
        {
            text: "Col5",
            width: 120
        },
        {
            text: "Col6",
            width: 120
        },
        {
            text: "Col7",
            width: 120
        },
        {
            text: "Col8",
            width: 120
        },
    ]
    groupModel: ["LW_CONST"]

    // Reserve for tableModel
    Text {
        // Only One, more leading to overlap
        text: "合并区域（行1列1至行4列12）"
        anchors.centerIn: parent
        font.pixelSize: 14
        color: "#666666"
    }
}

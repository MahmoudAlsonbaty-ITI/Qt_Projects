pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic


ApplicationWindow {
    id: window
    width: 640
    height: 480
    minimumWidth: 200
    minimumHeight: 250
    visible: true
    title: qsTr("Hello World")
    leftPadding: 5
    rightPadding: 5
    topPadding: 5
    bottomPadding: 5
    property int headerHeight: 50
    property bool wifi:true
    property bool audio:true
    property date currTime: new Date()
    FontLoader {
            id: icons
            source: "qrc:/iconsFont.ttf"
    }

    // Text {
    //         font.family: icons.name
    //         font.pixelSize: 24
    //         color: "#333333"
    //         text: "\ue8b8" // Unicode for the "settings" icon
    //     }

    Timer{
        running:true
        interval:1000
        repeat:true
        onTriggered:{
            window.currTime = new Date()
        }
    }
    background: Rectangle{
            // color:"yellow"
            height:parent.height
            width:parent.width
            // color: Qt.rgba(7, 6, 69,1)
            color:"#070645"
    }

    MyHeaderTime{
    id:headerTime
    }

    MyHeaderIcons{}

    MyHeaderDriver{}



    // BODY
    RowLayout{
        TapHandler{
            onTapped:{ console.log("Body Clicked")
            fotterRect.selected = 0
            }

        }
        anchors.top:headerTime.bottom
        // anchors.margins:15
        Layout.fillWidth:true
        Layout.fillHeight:true

        Rectangle {
            Layout.fillWidth:true
            implicitWidth: mapColumn.implicitWidth + 50    // 10 left + 10 right
            implicitHeight: mapColumn.implicitHeight + 20  // 10 top + 10 bottom
            radius:30

            color: "#0d0a40"
            border.color: "gray"

            TapHandler{
                onTapped:{ console.log("Map Clicked")
                }
            }

            ColumnLayout {
                id: mapColumn
                anchors.centerIn: parent
                spacing: 5

                RowLayout{
                    spacing:10
                    Text {
                        Layout.alignment: Qt.AlignHCenter
                        font.family: icons.name
                        font.pixelSize: 20
                        text: "\ue0c8"
                        color: "white"
                    }
                    Label {
                        Layout.alignment: Qt.AlignHCenter
                        font.pixelSize: window.headerHeight * 0.3
                        text: "Location"
                        color: "white"
                        }
                    }

                Image{
                    source:"qrc:/map.png"
                    sourceSize: Qt.size(300,300)
                }
            }


        }
    }

    //footer
    Rectangle{

        id:fotterRect
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: 5
        implicitHeight: footerRow.implicitHeight

        radius: 30

        color:"#0b0ebf"
        property int selected : 1
        RowLayout {
            id:footerRow
                Layout.fillWidth:true
                Layout.fillHeight:true
                Layout.minimumHeight:window.headerHeight
                // anchors.margins:10
                anchors.fill:parent
                uniformCellSizes:true

                Rectangle {
                                        Layout.fillWidth:true
                    implicitWidth: homeColumn.implicitWidth + 50    // 10 left + 10 right
                    implicitHeight: homeColumn.implicitHeight + 20  // 10 top + 10 bottom
                    topLeftRadius:30
                    bottomLeftRadius:30
                    color: fotterRect.selected === 0 ?"#2326d9" :"#1208a1"

                    TapHandler{
                        onTapped:{ console.log("Home Clicked")
                        fotterRect.selected = 0
                        }

                    }

                    ColumnLayout {
                        id: homeColumn
                        anchors.centerIn: parent
                        spacing: 5

                        Text {
                            Layout.alignment: Qt.AlignHCenter
                            font.family: icons.name
                            font.pixelSize: window.headerHeight * 0.7
                            text: "\ue88a"
                            color: "white"
                        }
                        Label {
                            Layout.alignment: Qt.AlignHCenter
                            font.pixelSize: window.headerHeight * 0.3
                            text: "Home"
                            color: "white"
                            }
                        }
                }

                Rectangle {
                    Layout.fillWidth:true
                    implicitWidth: navColumn.implicitWidth + 50    // 10 left + 10 right
                    implicitHeight: navColumn.implicitHeight + 20  // 10 top + 10 bottom
                    // topLeftRadius:30
                    // bottomLeftRadius:30
                    color: fotterRect.selected === 1 ?"#2326d9" :"#1208a1"

                    TapHandler{
                        onTapped:{ console.log("Navigation Clicked")
                        fotterRect.selected = 1
                        }

                    }

                    ColumnLayout {
                        id: navColumn
                        anchors.centerIn: parent
                        spacing: 5

                        Text {
                            Layout.alignment: Qt.AlignHCenter
                            font.family: icons.name
                            font.pixelSize: window.headerHeight * 0.7
                            text: "\ue55d"
                            color: "white"
                        }
                        Label {
                            Layout.alignment: Qt.AlignHCenter
                            font.pixelSize: window.headerHeight * 0.3
                            text: "Navigation"
                            color: "white"
                            }
                        }
                }

                Rectangle {
                                        Layout.fillWidth:true
                    implicitWidth: musicColumn.implicitWidth + 50    // 10 left + 10 right
                    implicitHeight: musicColumn.implicitHeight + 20  // 10 top + 10 bottom
                    // topLeftRadius:30
                    // bottomLeftRadius:30
                    color: fotterRect.selected === 2 ?"#2326d9" :"#1208a1"

                    TapHandler{
                        onTapped:{ console.log("Music Clicked")
                        fotterRect.selected = 2
                        }

                    }

                    ColumnLayout {
                        id: musicColumn
                        anchors.centerIn: parent
                        spacing: 5

                        Text {
                            Layout.alignment: Qt.AlignHCenter
                            font.family: icons.name
                            font.pixelSize: window.headerHeight * 0.7
                            text: "\ue405"
                            color: "white"
                        }
                        Label {
                            Layout.alignment: Qt.AlignHCenter
                            font.pixelSize: window.headerHeight * 0.3
                            text: "Music"
                            color: "white"
                            }
                        }
                }

                Rectangle {
                                        Layout.fillWidth:true
                    implicitWidth: phoneColumn.implicitWidth + 50    // 10 left + 10 right
                    implicitHeight: phoneColumn.implicitHeight + 20  // 10 top + 10 bottom
                    // topLeftRadius:30
                    // bottomLeftRadius:30
                    color: fotterRect.selected === 3 ?"#2326d9" :"#1208a1"

                    TapHandler{
                        onTapped:{ console.log("Phone Clicked")
                        fotterRect.selected = 3
                        }

                    }

                    ColumnLayout {
                        id: phoneColumn
                        anchors.centerIn: parent
                        spacing: 5

                        Text {
                            Layout.alignment: Qt.AlignHCenter
                            font.family: icons.name
                            font.pixelSize: window.headerHeight * 0.7
                            text: "\ue61d"
                            color: "white"
                        }
                        Label {
                            Layout.alignment: Qt.AlignHCenter
                            font.pixelSize: window.headerHeight * 0.3
                            text: "Phone"
                            color: "white"
                            }
                        }
                }

                Rectangle {
                                        Layout.fillWidth:true
                    implicitWidth: settingsColumn.implicitWidth + 50    // 10 left + 10 right
                    implicitHeight: settingsColumn.implicitHeight + 20  // 10 top + 10 bottom
                    topRightRadius:30
                    bottomRightRadius:30
                    color: fotterRect.selected === 4 ?"#2326d9" :"#1208a1"

                    TapHandler{
                        onTapped:{ console.log("Settings Clicked")
                        fotterRect.selected = 4
                        }

                    }

                    ColumnLayout {
                        id: settingsColumn
                        anchors.centerIn: parent
                        spacing: 5

                        Text {
                            Layout.alignment: Qt.AlignHCenter
                            font.family: icons.name
                            font.pixelSize: window.headerHeight * 0.7
                            text: "\ue8b8"
                            color: "white"
                        }
                        Label {
                            Layout.alignment: Qt.AlignHCenter
                            font.pixelSize: window.headerHeight * 0.3
                            text: "Settings"
                            color: "white"
                            }
                        }
                }
        }

    }




    component MyHeaderTime: Rectangle{
        // color:"yellow"

        height:window.headerHeight
        anchors.left : parent.left
        anchors.right: parent.right
        radius:20
        gradient: Gradient {
            orientation: Gradient.Horizontal // Defaults to Gradient.Vertical
            GradientStop { position: 0.0; color: "#4340ed" }
            GradientStop { position: 0.6; color: "#0e0c70" }
            // GradientStop { position: 1.0; color: Qt.rgba(0, 1, 0, 1) }
        }


        Label {
            // verticalAlignment: Text.AlignVCenter
            // horizontalAlignment: Text.AlignHCenter
            // anchors.centerIn:parent

            anchors.verticalCenter:parent.verticalCenter
            anchors.horizontalCenter:parent.horizontalCenter

            id: timeText
            font.pixelSize: window.headerHeight*0.4
            text: window.currTime.toLocaleTimeString()
            color:"white"
        }
    }

    component MyHeaderIcons:  Row{
        // anchors.left: anchors.left
        height:window.headerHeight
        spacing:5

        Text {
            id: bluetoothIcon
                        anchors.verticalCenter:parent.verticalCenter
            font.family : icons.name
            font.pixelSize: window.headerHeight*0.6
            text: "\ue1a7"
                        color:"white"
        }
        Text {
            id: wifiIcon
                        anchors.verticalCenter:parent.verticalCenter
            font.family : icons.name
            font.pixelSize: window.headerHeight*0.6
            text: window.wifi ? "\ue63e" : "\ue648"
            TapHandler{
                onTapped:{
                    window.wifi = !window.wifi
                }
            }
                        color:"white"
        }
        Text {
            id: audioIcon
                        anchors.verticalCenter:parent.verticalCenter
            font.family : icons.name
            font.pixelSize: window.headerHeight*0.6
            text: window.audio ? "\ue050" : "\ue04f"
            TapHandler{
                onTapped:{
                    window.audio = !window.audio
                }
            }
                        color:"white"
        }
        Label {
            anchors.verticalCenter:parent.verticalCenter
            id: audioLevel
            font.pixelSize: window.headerHeight*0.5
            text: "50"
                        color:"white"
        }
    }

    component MyHeaderDriver:     Row{
        height: window.headerHeight
        anchors.right : parent.right
        anchors.verticalCenter: verticalCenter
        anchors.rightMargin: 10
        Text {
            id: userIcon
            font.family : icons.name
            font.pixelSize: window.headerHeight*0.6
            anchors.verticalCenter:parent.verticalCenter
            text: "\ue853"
            color:"white"
            TapHandler{
                onTapped:{
                    console.log("Clicked user")
                }
            }
        }
        Label {
            anchors.verticalCenter:parent.verticalCenter
            id: driverName
            font.pixelSize: window.headerHeight*0.5
            text: "Driver"
            color: "white"
        }
    }
}

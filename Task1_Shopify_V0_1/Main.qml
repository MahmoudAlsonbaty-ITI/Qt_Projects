import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import QtMultimedia

//Trying to reuse the column
ApplicationWindow {
    id: window
    width: 640
    height: 480
    minimumWidth: 200
    minimumHeight: 250
    visible: true
    title: qsTr("Hello World")
    property bool lightMode: Application.styleHints.colorScheme === Qt.Light
    property color reallyDark: "#1f1f1f"
    property color dark: "#262626"
    property color reallyLight: "#e7e7e7"
    property color light: "#e0e0e0"
    property bool splashOver: false


    background: Rectangle{
        visible: window.splashOver
        color:"#95BF47"
    }

    Video {
        id:splashVideo
        visible: !window.splashOver
        anchors.fill: parent
        source:"qrc:/assets/shopify_splash_screen.mp4"
        autoPlay: true
        Keys.onSpacePressed: {}
        Keys.onRightPressed: {}
        Keys.onLeftPressed: {}
        Timer{
            interval : 3000
            running: true
            repeat: false
            onTriggered:{
                console.log("Timer Finished")
                window.splashOver = true
                splashVideo.stop()

            }
        }
    }

    header:
        ToolBar{
        visible: window.splashOver
        anchors.left:parent.left
        anchors.right:parent.right
        height: 50
        Layout.fillWidth:true
        background: Rectangle{
            color:"green"
        }
        Row{
            anchors.fill:parent
            spacing:10
            Image{
                anchors.verticalCenter: parent.verticalCenter
                source:"qrc:/assets/shopifyLogo.png"
                sourceSize: Qt.size(45,45)
                TapHandler{
                    onTapped:{
                        console.log("USER IS CLICKING THE ICON!")
                    }
                }
            }

            Label{
                anchors.centerIn:parent
                font.pixelSize: 30
                text: "Shopify"
                color:"white"
                font.family: "Roboto"
                Layout.fillWidth:true

            }
        }
    }

    Flickable{
        visible: window.splashOver
        anchors.fill:parent
        topMargin:10
        contentHeight:300
        contentWidth:myRow.width
        flickableDirection: Flickable.HorizontalFlick
        Row{
            id:myRow
            spacing:10

            MyColumn{
                path:"qrc:/assets/jacket_1.jpg"
                myName:"Winter Jacket"
                price:5000
            }
            MyColumn{
                path:"qrc:/assets/jacket_2.jpg"
                myName:"Winter Jacket 2"
                price:6000
            }
            MyColumn{
                path:"qrc:/assets/jacket_3.jpeg"
                myName:"Autmun Jacket"
                price:7000
            }
            MyColumn{
                path:"qrc:/assets/jacket_4.jpg"
                myName:"Traveler Jacket"
                price:8000
            }

        }
    }
    component MyColumn: Column{
        required property string path
        required property string myName
        required property int price
        TapHandler{
            onTapped:{
                console.log("USER IS CLICKING THE "+parent.myName)
            }
        }
        spacing:20
            Image{
                // anchors.verticalCenter: parent.verticalCenter
                source: parent.path
                sourceSize: Qt.size(250,250)
            }
            Label{
                width:parent.width
                horizontalAlignment: Text.AlignHCenter
                font.pixelSize: 20
                text: parent.myName
                color:"white"
                font.family: "Roboto"

            }
            Label{
                // anchors.centerIn:parent
                width:parent.width
                                horizontalAlignment: Text.AlignHCenter
                font.pixelSize: 15
                text: parent.price+" EGP"
                color:"white"
                font.family: "Roboto"
                font.italic: true
                // Layout.fillWidth:true

            }

    }


}

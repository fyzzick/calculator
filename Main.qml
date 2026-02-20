import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Window {
    width: 300
    height: 520
    visible: true
    title: qsTr("Calculator")
    color: "#024873"

    property bool waitingForCode: false
    property string enteredCode: ""
    property bool secretMenuActive: false

    Timer {
        id: longPressTimer
        interval: 4000
        onTriggered: {
            waitingForCode = true
            codeTimer.restart()
            enteredCode = ""
            console.log("Enter a code")
        }
    }

    Timer {
        id: codeTimer
        interval: 5000
        onTriggered: {
            waitingForCode = false
            enteredCode = ""
            console.log("Times up!")
        }
    }

    Rectangle {
            id: secretMenu
            anchors.fill: parent
            color: "#024873"
            visible: secretMenuActive

            Text {
                anchors.centerIn: parent
                text: "Секретное меню"
                font.family: "Open Sans"
                font.weight: Font.DemiBold
                font.pointSize: 24
                color: "#FFFFFF"
            }

            RoundButton {
                anchors.bottom: parent.bottom
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottomMargin: 20
                contentItem: Text {
                    text: "Назад"
                    font.family: "Open Sans"
                    font.weight: Font.DemiBold
                    color: "#FFFFFF"
                    font.pointSize: 18
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
                onClicked: secretMenuActive = false
                background: Rectangle {
                    color: parent.pressed ? "#F7E425" : "#0889A6"
                    radius: parent.radius
                    width: 120
                    height: 60
                }
                width: 120
                height: 50
            }
        }

    Rectangle {
        anchors.fill: parent
        color: "#024873"
        visible: !secretMenuActive

        Rectangle {
            width: parent.width
            height: parent.height/5
            x: 0
            y: 0
            color: "#04BFAD"
        }

        ColumnLayout {
            anchors.fill: parent
            spacing: 10

            Rectangle {
                id: displayRect
                Layout.preferredWidth: parent.width
                Layout.preferredHeight: 150
                color: "#04BFAD"
                radius: 30

                Text {
                    text: calculator.displayPreviousExpression === "" ? "" : calculator.displayPreviousExpression
                    font.family: "Open Sans"
                    font.weight: Font.DemiBold
                    anchors.fill: parent
                    horizontalAlignment: Text.AlignRight
                    verticalAlignment: Text.AlignVCenter
                    font.pointSize: 14
                    color: "#FFFFFF"
                    padding: 10
                }

                Text {
                    id:display
                    text: calculator.displayText === "" ? "0" : calculator.displayText
                    font.family: "Open Sans"
                    font.weight: Font.DemiBold
                    anchors.fill: parent
                    horizontalAlignment: Text.AlignRight
                    verticalAlignment: Text.AlignBottom
                    font.pointSize: 28
                    color: "#FFFFFF"
                    padding: 10
                }
            }

            Row {
                        spacing: 10
                        anchors.horizontalCenter: parent.horizontalCenter

                        RoundButton {
                            contentItem: Text {
                                text: "()"
                                font.family: "Open Sans"
                                font.weight: Font.DemiBold
                                color: "#FFFFFF"
                                font.pointSize: 16
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: calculator.input("(")
                            background: Rectangle { color: parent.pressed ? "#F7E425" : "#0889A6"; radius: parent.radius }
                            width: 60; height: 60
                        }
                        RoundButton {
                            text: "+/_"
                            font.family: "Open Sans"
                            font.weight: Font.DemiBold
                            onClicked: calculator.input("±")
                            background: Rectangle { color: parent.pressed ? "#F7E425" : "#0889A6"; radius: parent.radius }
                            width: 60; height: 60
                            font.pointSize: 18
                        }
                        RoundButton {
                            text: "%"
                            font.family: "Open Sans"
                            font.weight: Font.DemiBold
                            onClicked: calculator.input("%")
                            background: Rectangle { color: parent.pressed ? "#F7E425" : "#0889A6"; radius: parent.radius }
                            width: 60; height: 60
                            font.pointSize: 18
                        }
                        RoundButton  {
                            text: "÷"
                            font.family: "Open Sans"
                            font.weight: Font.DemiBold
                            onClicked: calculator.input("÷")
                            background: Rectangle { color: parent.pressed ? "#F7E425" : "#0889A6"; radius: parent.radius }
                            width: 60; height: 60
                            font.pointSize: 18
                        }
                    }

            Row {
                        spacing: 10
                        anchors.horizontalCenter: parent.horizontalCenter

                        RoundButton {
                            contentItem: Text {
                                text: "7"
                                font.family: "Open Sans"
                                font.weight: Font.DemiBold
                                color: parent.pressed ? "#FFFFFF" : "#024873"
                                font.pointSize: 18
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: calculator.input("7")
                            background: Rectangle { color: parent.pressed ? "#04BFAD" : "#B0D1D8"; radius: parent.radius }
                            width: 60; height: 60
                        }

                        RoundButton {
                            contentItem: Text {
                                text: "8"
                                font.family: "Open Sans"
                                font.weight: Font.DemiBold
                                color: parent.pressed ? "#FFFFFF" : "#024873"
                                font.pointSize: 18
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: calculator.input("8")
                            background: Rectangle { color: parent.pressed ? "#04BFAD" : "#B0D1D8"; radius: parent.radius }
                            width: 60; height: 60
                        }

                        RoundButton {
                            contentItem: Text {
                                text: "9"
                                font.family: "Open Sans"
                                font.weight: Font.DemiBold
                                color: parent.pressed ? "#FFFFFF" : "#024873"
                                font.pointSize: 18
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: calculator.input("9")
                            background: Rectangle { color: parent.pressed ? "#04BFAD" : "#B0D1D8"; radius: parent.radius }
                            width: 60; height: 60
                        }

                        RoundButton  {
                            text: "×"
                            font.family: "Open Sans"
                            font.weight: Font.DemiBold
                            onClicked: calculator.input("x")
                            background: Rectangle { color: parent.pressed ? "#F7E425" : "#0889A6"; radius: parent.radius }
                            width: 60; height: 60
                            font.pointSize: 22
                        }
                    }

            Row {
                        spacing: 10
                        anchors.horizontalCenter: parent.horizontalCenter

                        RoundButton {
                            contentItem: Text {
                                text: "4"
                                font.family: "Open Sans"
                                font.weight: Font.DemiBold
                                color: parent.pressed ? "#FFFFFF" : "#024873"
                                font.pointSize: 18
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: calculator.input("4")
                            background: Rectangle { color: parent.pressed ? "#04BFAD" : "#B0D1D8"; radius: parent.radius }
                            width: 60; height: 60
                        }

                        RoundButton {
                            contentItem: Text {
                                text: "5"
                                font.family: "Open Sans"
                                font.weight: Font.DemiBold
                                color: parent.pressed ? "#FFFFFF" : "#024873"
                                font.pointSize: 18
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: calculator.input("5")
                            background: Rectangle { color: parent.pressed ? "#04BFAD" : "#B0D1D8"; radius: parent.radius }
                            width: 60; height: 60
                        }

                        RoundButton {
                            contentItem: Text {
                                text: "6"
                                font.family: "Open Sans"
                                font.weight: Font.DemiBold
                                color: parent.pressed ? "#FFFFFF" : "#024873"
                                font.pointSize: 18
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: calculator.input("6")
                            background: Rectangle { color: parent.pressed ? "#04BFAD" : "#B0D1D8"; radius: parent.radius }
                            width: 60; height: 60
                        }

                        RoundButton  {
                            text: "—"
                            font.family: "Open Sans"
                            font.weight: Font.DemiBold
                            onClicked: calculator.input("-")
                            background: Rectangle { color: parent.pressed ? "#F7E425" : "#0889A6"; radius: parent.radius }
                            width: 60; height: 60
                            font.pointSize: 16
                        }
                    }

            Row {
                        spacing: 10
                        anchors.horizontalCenter: parent.horizontalCenter

                        RoundButton {
                            contentItem: Text {
                                text: "1"
                                font.family: "Open Sans"
                                font.weight: Font.DemiBold
                                color: parent.pressed ? "#FFFFFF" : "#024873"
                                font.pointSize: 18
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: {
                                if (waitingForCode){
                                    checkCode("1")
                                }
                                else{
                                    calculator.input("1")
                                }
                            }
                            background: Rectangle { color: parent.pressed ? "#04BFAD" : "#B0D1D8"; radius: parent.radius }
                            width: 60; height: 60
                        }

                        RoundButton {
                            contentItem: Text {
                                text: "2"
                                font.family: "Open Sans"
                                font.weight: Font.DemiBold
                                color: parent.pressed ? "#FFFFFF" : "#024873"
                                font.pointSize: 18
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: {
                                if (waitingForCode){
                                    checkCode("2")
                                }
                                else{
                                    calculator.input("2")
                                }
                            }

                            background: Rectangle { color: parent.pressed ? "#04BFAD" : "#B0D1D8"; radius: parent.radius }
                            width: 60; height: 60
                        }

                        RoundButton {
                            contentItem: Text {
                                text: "3"
                                font.family: "Open Sans"
                                font.weight: Font.DemiBold
                                color: parent.pressed ? "#FFFFFF" : "#024873"
                                font.pointSize: 18
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: {
                                if (waitingForCode){
                                    checkCode("3")
                                }
                                else{
                                    calculator.input("3")
                                }
                            }

                            background: Rectangle { color: parent.pressed ? "#04BFAD" : "#B0D1D8"; radius: parent.radius }
                            width: 60; height: 60
                        }

                        RoundButton  {
                            text: "+"
                            font.family: "Open Sans"
                            font.weight: Font.DemiBold
                            onClicked: calculator.input("+")
                            background: Rectangle { color: parent.pressed ? "#F7E425" : "#0889A6"; radius: parent.radius }
                            width: 60; height: 60
                            font.pointSize: 22
                        }
                    }

            Row {
                        spacing: 10
                        anchors.horizontalCenter: parent.horizontalCenter

                        RoundButton {
                            contentItem: Text {
                                text: "C"
                                font.family: "Open Sans"
                                font.weight: Font.DemiBold
                                color: "#FFFFFF"
                                font.pointSize: 18
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: calculator.input("C")
                            background: Rectangle { color: parent.pressed ? "#F25E5E" : "#F8AEAE"; radius: parent.radius }
                            width: 60; height: 60
                        }

                        RoundButton {
                            contentItem: Text {
                                text: "0"
                                font.family: "Open Sans"
                                font.weight: Font.DemiBold
                                color: parent.pressed ? "#FFFFFF" : "#024873"
                                font.pointSize: 18
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: calculator.input("0")
                            background: Rectangle { color: parent.pressed ? "#04BFAD" : "#B0D1D8"; radius: parent.radius }
                            width: 60; height: 60
                        }

                        RoundButton {
                            contentItem: Text {
                                text: "."
                                font.family: "Open Sans"
                                font.weight: Font.DemiBold
                                color: parent.pressed ? "#FFFFFF" : "#024873"
                                font.pointSize: 18
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: calculator.input(".")
                            background: Rectangle { color: parent.pressed ? "#04BFAD" : "#B0D1D8"; radius: parent.radius }
                            width: 60; height: 60
                        }

                        RoundButton  {
                            contentItem: Text {
                                text: "="
                                font.family: "Open Sans"
                                font.weight: Font.DemiBold
                                color: "#FFFFFF"
                                font.pointSize: 22
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: calculator.calculate()
                            onPressed: longPressTimer.start()
                            onReleased: longPressTimer.stop()
                            onCanceled: longPressTimer.stop()

                            background: Rectangle { color: parent.pressed ? "#F7E425" : "#0889A6"; radius: parent.radius }
                            width: 60; height: 60
                            }
                        }
                    }
        }

    function checkCode(digit) {
            if (!waitingForCode) return

            enteredCode += digit
            console.log("Entered: " + enteredCode)

            if (enteredCode === "123") {
                waitingForCode = false
                codeTimer.stop()
                secretMenuActive = true
                enteredCode = ""
                console.log("Secret menu!")
            } else if (enteredCode.length >= 3) {
                enteredCode = ""
                console.log("Incorrect code")
            }
        }
    }

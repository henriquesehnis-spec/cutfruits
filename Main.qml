import QtQuick 2.15
import QtQuick.Window 2.15

Window {
    id: mainWindow
    width: 800
    height: 600
    visible: true
    title: "切水果游戏原型"
    color: "#2C3E50" // 深色背景

    property int score: 0

    // 动态创建水果的组件工厂
    Component {
        id: fruitComponent
        Fruit {}
    }

    // 分数显示
    Text {
        text: "Score: " + score
        font.pixelSize: 32
        font.bold: true
        color: "white"
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.margins: 20
        z: 10 // 确保分数在最上层
    }

    // 用于容纳所有生成的水果
    Item {
        id: gameArea
        anchors.fill: parent

        // 生成水果的定时器
        Timer {
            interval: 1000 // 每秒生成一个或多个水果
            running: true
            repeat: true
            onTriggered: {
                // 每次随机生成 1 到 3 个水果
                let count = Math.floor(Math.random() * 3) + 1;
                for (let i = 0; i < count; i++) {
                    spawnFruit();
                }
            }
        }
    }

    // 触摸/鼠标区域，用于处理玩家的“切”动作
    MouseArea {
        anchors.fill: parent
        // hoverEnabled: false // 只有按下拖动时才生效

        onPositionChanged: (mouse) => {
            if (pressed) {
                checkCollision(mouse.x, mouse.y);
            }
        }
    }

    // --- 核心逻辑函数 ---

    // 生成水果的函数
    function spawnFruit() {
        if (fruitComponent.status === Component.Ready) {
            // 在屏幕底部随机水平位置生成
            let startX = Math.random() * (mainWindow.width - 100) + 50;
            let startY = mainWindow.height + 50;

            fruitComponent.createObject(gameArea, { "x": startX, "y": startY });
        }
    }

    // 碰撞检测函数：判断划过的点是否在水果范围内
    function checkCollision(mouseX, mouseY) {
        // 遍历 gameArea 中的所有子元素 (即所有水果)
        for (let i = 0; i < gameArea.children.length; i++) {
            let item = gameArea.children[i];

            // 确保是我们生成的水果，且还没有被切过
            if (item.objectName === "fruit" && !item.isCut) {
                // 计算鼠标点到水果中心的距离
                let centerX = item.x + item.width / 2;
                let centerY = item.y + item.height / 2;

                let dx = centerX - mouseX;
                let dy = centerY - mouseY;
                let distance = Math.sqrt(dx * dx + dy * dy);

                // 如果距离小于水果半径加上一定误差（刀锋范围），则算作切中！
                if (distance < (item.width / 2 + 20)) {
                    item.cut();
                    score += 10; // 加分
                }
            }
        }
    }
}
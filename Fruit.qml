import QtQuick 2.15

Item {
    id: rootItem
    width: 80
    height: 80
    objectName: "fruit" // 用于在主界面中识别它

    // 物理属性
    property real vx: (Math.random() - 0.5) * 10 // 水平随机速度
    property real vy: -15 - Math.random() * 5    // 垂直向上的初始速度
    property real gravity: 0.4                   // 重力加速度
    property bool isCut: false                   // 是否被切开

    // 使用颜色方块暂时代替水果图片 (后续你可以换成 Image 组件)
    Rectangle {
        id: fruitShape
        anchors.fill: parent
        radius: width / 2
        color: ["#FF3B30", "#FFCC00", "#4CD964", "#FF9500"][Math.floor(Math.random() * 4)]
        border.color: "white"
        border.width: 2
    }

    // 物理引擎定时器：计算抛物线运动
    Timer {
        interval: 16 // 约 60 帧每秒 (1000ms / 60 ≈ 16ms)
        running: true
        repeat: true
        onTriggered: {
            // 更新位置
            rootItem.x += vx
            rootItem.y += vy
            // 应用重力
            vy += gravity
            // 旋转效果
            rootItem.rotation += vx * 1.5

            // 如果掉出屏幕底部，则销毁该对象以释放内存
            if (rootItem.y > 1000) {
                rootItem.destroy()
            }
        }
    }

    // 暴露一个切开的方法
    function cut() {
        if (isCut) return;
        isCut = true;

        // 被切开后的视觉效果：变成灰色并变小（模拟被切碎）
        fruitShape.color = "#888888"
        fruitShape.scale = 0.5

        // 切开后向两侧飞出
        vx = vx > 0 ? vx + 5 : vx - 5;
    }
}
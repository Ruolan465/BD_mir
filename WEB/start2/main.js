const brick = [
        { width: 50, height: 40 },
        { width: 70, height: 80},
        { width: 100, height: 60},
        { width: 150, height: 95 },
        { width: 38, height: 75}
]
const root = document.createElement('div')
root.className = 'container'
for (let i = 0; i < brick.length; i++) {
const NowBrick = brick[i]
const bricks = document.createElement('div')
bricks.className = 'brick'
bricks.style.width = NowBrick.width + 'px'
bricks.style.height = NowBrick.height + 'px'
root.appendChild(bricks)
}
document.body.appendChild(root)
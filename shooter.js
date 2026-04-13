class SpaceShooterGame {
    constructor() {
        this.canvas = document.getElementById('gameCanvas');
        this.ctx = this.canvas.getContext('2d');
        this.scoreElement = document.getElementById('score');
        this.meteorsDestroyedElement = document.getElementById('meteors-destroyed');
        this.healthElement = document.getElementById('health');
        this.gameOverElement = document.getElementById('gameOver');
        this.upgradePanelElement = document.getElementById('upgradePanel');
        this.finalScoreElement = document.getElementById('final-score');
        this.restartBtn = document.getElementById('restart-btn');
        
        this.gameState = 'playing'; // 'playing', 'gameOver', 'upgrade'
        this.score = 0;
        this.meteorsDestroyed = 0;
        this.meteorsToUpgrade = 5;
        
        // 飞船属性
        this.ship = {
            x: this.canvas.width / 2 - 25,
            y: this.canvas.height - 80,
            width: 50,
            height: 50,
            speed: 5,
            health: 100,
            maxHealth: 100,
            damage: 10,
            fireRate: 200, // 射击冷却时间（毫秒）
            lastShot: 0
        };
        
        this.keys = {};
        this.bullets = [];
        this.meteors = [];
        this.particles = [];
        this.meteorSpawnRate = 1000; // 毫秒
        this.lastMeteorSpawn = 0;
        
        this.initializeEventListeners();
        this.gameLoop();
    }
    
    initializeEventListeners() {
        // 键盘事件
        document.addEventListener('keydown', (e) => {
            this.keys[e.code] = true;
            if (e.code === 'Space') {
                e.preventDefault();
            }
        });
        
        document.addEventListener('keyup', (e) => {
            this.keys[e.code] = false;
        });
        
        // 重新开始按钮
        this.restartBtn.addEventListener('click', () => this.restartGame());
        
        // 升级按钮
        document.querySelectorAll('.upgrade-btn').forEach(btn => {
            btn.addEventListener('click', (e) => {
                const upgradeType = e.target.closest('.upgrade-btn').dataset.upgrade;
                this.applyUpgrade(upgradeType);
            });
        });
    }
    
    updateShip() {
        // 移动控制
        if ((this.keys['ArrowUp'] || this.keys['KeyW']) && this.ship.y > 0) {
            this.ship.y -= this.ship.speed;
        }
        if ((this.keys['ArrowDown'] || this.keys['KeyS']) && this.ship.y < this.canvas.height - this.ship.height) {
            this.ship.y += this.ship.speed;
        }
        if ((this.keys['ArrowLeft'] || this.keys['KeyA']) && this.ship.x > 0) {
            this.ship.x -= this.ship.speed;
        }
        if ((this.keys['ArrowRight'] || this.keys['KeyD']) && this.ship.x < this.canvas.width - this.ship.width) {
            this.ship.x += this.ship.speed;
        }
        
        // 射击控制
        if (this.keys['Space'] && Date.now() - this.ship.lastShot > this.ship.fireRate) {
            this.shoot();
            this.ship.lastShot = Date.now();
        }
    }
    
    shoot() {
        this.bullets.push({
            x: this.ship.x + this.ship.width / 2 - 2,
            y: this.ship.y,
            width: 4,
            height: 15,
            speed: 8,
            damage: this.ship.damage
        });
    }
    
    updateBullets() {
        for (let i = this.bullets.length - 1; i >= 0; i--) {
            const bullet = this.bullets[i];
            bullet.y -= bullet.speed;
            
            // 移除超出画布的子弹
            if (bullet.y < -bullet.height) {
                this.bullets.splice(i, 1);
            }
        }
    }
    
    spawnMeteor() {
        const now = Date.now();
        if (now - this.lastMeteorSpawn > this.meteorSpawnRate) {
            const x = Math.random() * (this.canvas.width - 50);
            const size = 30 + Math.random() * 40;
            this.meteors.push({
                x: x,
                y: -size,
                width: size,
                height: size,
                speed: 2 + Math.random() * 3,
                health: size / 5,
                maxHealth: size / 5
            });
            this.lastMeteorSpawn = now;
        }
    }
    
    updateMeteors() {
        for (let i = this.meteors.length - 1; i >= 0; i--) {
            const meteor = this.meteors[i];
            meteor.y += meteor.speed;
            
            // 移除超出画布的陨石
            if (meteor.y > this.canvas.height) {
                this.meteors.splice(i, 1);
            }
        }
    }
    
    checkCollisions() {
        // 子弹与陨石碰撞
        for (let i = this.bullets.length - 1; i >= 0; i--) {
            const bullet = this.bullets[i];
            
            for (let j = this.meteors.length - 1; j >= 0; j--) {
                const meteor = this.meteors[j];
                
                if (this.isColliding(bullet, meteor)) {
                    // 陨石受到伤害
                    meteor.health -= bullet.damage;
                    this.bullets.splice(i, 1);
                    
                    // 生成击中粒子效果
                    this.createExplosion(meteor.x + meteor.width / 2, meteor.y + meteor.height / 2, '#e94560');
                    
                    if (meteor.health <= 0) {
                        // 陨石被摧毁
                        this.meteors.splice(j, 1);
                        this.score += 10;
                        this.meteorsDestroyed++;
                        
                        // 生成爆炸效果
                        this.createExplosion(meteor.x + meteor.width / 2, meteor.y + meteor.height / 2, '#ff6b81');
                        
                        // 检查是否可以升级
                        if (this.meteorsDestroyed % this.meteorsToUpgrade === 0) {
                            this.showUpgradePanel();
                        }
                    }
                    break;
                }
            }
        }
        
        // 飞船与陨石碰撞
        for (let i = this.meteors.length - 1; i >= 0; i--) {
            const meteor = this.meteors[i];
            
            if (this.isColliding(this.ship, meteor)) {
                // 飞船受到伤害
                this.ship.health -= 10;
                this.meteors.splice(i, 1);
                
                // 生成碰撞效果
                this.createExplosion(this.ship.x + this.ship.width / 2, this.ship.y + this.ship.height / 2, '#ff4757');
                
                if (this.ship.health <= 0) {
                    this.gameOver();
                }
                break;
            }
        }
    }
    
    isColliding(rect1, rect2) {
        return rect1.x < rect2.x + rect2.width &&
               rect1.x + rect1.width > rect2.x &&
               rect1.y < rect2.y + rect2.height &&
               rect1.y + rect1.height > rect2.y;
    }
    
    createExplosion(x, y, color) {
        for (let i = 0; i < 10; i++) {
            this.particles.push({
                x: x,
                y: y,
                vx: (Math.random() - 0.5) * 8,
                vy: (Math.random() - 0.5) * 8,
                radius: 2 + Math.random() * 3,
                color: color,
                life: 1.0,
                decay: 0.02
            });
        }
    }
    
    updateParticles() {
        for (let i = this.particles.length - 1; i >= 0; i--) {
            const particle = this.particles[i];
            particle.x += particle.vx;
            particle.y += particle.vy;
            particle.life -= particle.decay;
            particle.vy += 0.1; // 重力效果
            
            if (particle.life <= 0) {
                this.particles.splice(i, 1);
            }
        }
    }
    
    draw() {
        // 清空画布
        this.ctx.fillStyle = '#000000';
        this.ctx.fillRect(0, 0, this.canvas.width, this.canvas.height);
        
        // 绘制星星背景
        this.drawStars();
        
        // 绘制飞船
        this.drawShip();
        
        // 绘制子弹
        this.drawBullets();
        
        // 绘制陨石
        this.drawMeteors();
        
        // 绘制粒子
        this.drawParticles();
        
        // 绘制飞船生命值条
        this.drawShipHealth();
    }
    
    drawStars() {
        this.ctx.fillStyle = '#ffffff';
        for (let i = 0; i < 100; i++) {
            const x = (i * 137.5) % this.canvas.width;
            const y = (i * 197.5) % this.canvas.height;
            const radius = Math.random() * 2;
            this.ctx.beginPath();
            this.ctx.arc(x, y, radius, 0, Math.PI * 2);
            this.ctx.fill();
        }
    }
    
    drawShip() {
        this.ctx.fillStyle = '#00ff00';
        // 飞船主体
        this.ctx.beginPath();
        this.ctx.moveTo(this.ship.x + this.ship.width / 2, this.ship.y);
        this.ctx.lineTo(this.ship.x, this.ship.y + this.ship.height);
        this.ctx.lineTo(this.ship.x + this.ship.width, this.ship.y + this.ship.height);
        this.ctx.closePath();
        this.ctx.fill();
        
        // 飞船窗户
        this.ctx.fillStyle = '#00bfff';
        this.ctx.beginPath();
        this.ctx.arc(this.ship.x + this.ship.width / 2, this.ship.y + 15, 8, 0, Math.PI * 2);
        this.ctx.fill();
    }
    
    drawBullets() {
        this.ctx.fillStyle = '#00ff00';
        for (const bullet of this.bullets) {
            this.ctx.fillRect(bullet.x, bullet.y, bullet.width, bullet.height);
        }
    }
    
    drawMeteors() {
        for (const meteor of this.meteors) {
            this.ctx.fillStyle = '#8b4513';
            this.ctx.fillRect(meteor.x, meteor.y, meteor.width, meteor.height);
            
            // 绘制陨石生命值条
            const healthPercent = meteor.health / meteor.maxHealth;
            this.ctx.fillStyle = '#333333';
            this.ctx.fillRect(meteor.x, meteor.y - 10, meteor.width, 5);
            this.ctx.fillStyle = healthPercent > 0.5 ? '#4CAF50' : healthPercent > 0.2 ? '#FFC107' : '#F44336';
            this.ctx.fillRect(meteor.x, meteor.y - 10, meteor.width * healthPercent, 5);
        }
    }
    
    drawParticles() {
        for (const particle of this.particles) {
            this.ctx.save();
            this.ctx.globalAlpha = particle.life;
            this.ctx.fillStyle = particle.color;
            this.ctx.beginPath();
            this.ctx.arc(particle.x, particle.y, particle.radius, 0, Math.PI * 2);
            this.ctx.fill();
            this.ctx.restore();
        }
    }
    
    drawShipHealth() {
        const healthPercent = this.ship.health / this.ship.maxHealth;
        
        // 生命值条背景
        this.ctx.fillStyle = '#333333';
        this.ctx.fillRect(10, 10, 200, 20);
        
        // 生命值条
        this.ctx.fillStyle = healthPercent > 0.5 ? '#4CAF50' : healthPercent > 0.2 ? '#FFC107' : '#F44336';
        this.ctx.fillRect(10, 10, 200 * healthPercent, 20);
        
        // 生命值文字
        this.ctx.fillStyle = '#ffffff';
        this.ctx.font = '14px Arial';
        this.ctx.textAlign = 'center';
        this.ctx.fillText(`生命值: ${this.ship.health}/${this.ship.maxHealth}`, 110, 25);
    }
    
    updateUI() {
        this.scoreElement.textContent = this.score;
        this.meteorsDestroyedElement.textContent = this.meteorsDestroyed;
        this.healthElement.textContent = this.ship.health;
    }
    
    showUpgradePanel() {
        this.gameState = 'upgrade';
        this.upgradePanelElement.style.display = 'flex';
    }
    
    hideUpgradePanel() {
        this.upgradePanelElement.style.display = 'none';
        this.gameState = 'playing';
    }
    
    applyUpgrade(upgradeType) {
        switch (upgradeType) {
            case 'fireRate':
                this.ship.fireRate = Math.max(50, this.ship.fireRate - 30);
                break;
            case 'damage':
                this.ship.damage += 5;
                break;
            case 'speed':
                this.ship.speed += 2;
                break;
        }
        this.hideUpgradePanel();
    }
    
    gameOver() {
        this.gameState = 'gameOver';
        this.finalScoreElement.textContent = this.score;
        this.gameOverElement.style.display = 'flex';
    }
    
    restartGame() {
        this.gameState = 'playing';
        this.score = 0;
        this.meteorsDestroyed = 0;
        
        // 重置飞船属性
        this.ship = {
            x: this.canvas.width / 2 - 25,
            y: this.canvas.height - 80,
            width: 50,
            height: 50,
            speed: 5,
            health: 100,
            maxHealth: 100,
            damage: 10,
            fireRate: 200,
            lastShot: 0
        };
        
        this.bullets = [];
        this.meteors = [];
        this.particles = [];
        this.lastMeteorSpawn = 0;
        
        this.gameOverElement.style.display = 'none';
        this.upgradePanelElement.style.display = 'none';
        this.updateUI();
    }
    
    gameLoop() {
        if (this.gameState === 'playing') {
            this.updateShip();
            this.updateBullets();
            this.spawnMeteor();
            this.updateMeteors();
            this.checkCollisions();
            this.updateParticles();
            this.draw();
            this.updateUI();
        }
        
        requestAnimationFrame(() => this.gameLoop());
    }
}

window.addEventListener('DOMContentLoaded', () => {
    new SpaceShooterGame();
});
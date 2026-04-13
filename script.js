class TreeGame {
    constructor() {
        this.wood = 0;
        this.axeLevel = 1;
        this.baseDamage = 1;
        this.damageLevel = 1;
        this.axeDamage = 1;
        this.speedLevel = 1;
        this.chopCooldown = 300;
        this.critLevel = 1;
        this.critChance = 0;
        this.critMultiplier = 2;
        this.treeHealth = 100;
        this.maxTreeHealth = 100;
        this.isChopping = false;
        
        this.initializeElements();
        this.bindEvents();
        this.updateDisplay();
    }
    
    initializeElements() {
        this.woodCountElement = document.getElementById('wood-count');
        this.axeLevelElement = document.getElementById('axe-level');
        this.axeDamageElement = document.getElementById('axe-damage');
        this.chopSpeedElement = document.getElementById('chop-speed');
        this.critChanceElement = document.getElementById('crit-chance');
        this.healthBarElement = document.getElementById('health-bar');
        this.healthTextElement = document.getElementById('health-text');
        this.chopBtn = document.getElementById('chop-btn');
        
        this.upgradeDamageBtn = document.getElementById('upgrade-damage-btn');
        this.damageLevelElement = document.getElementById('damage-level');
        this.damageCostElement = document.getElementById('damage-cost');
        
        this.upgradeSpeedBtn = document.getElementById('upgrade-speed-btn');
        this.speedLevelElement = document.getElementById('speed-level');
        this.speedCostElement = document.getElementById('speed-cost');
        
        this.upgradeCritBtn = document.getElementById('upgrade-crit-btn');
        this.critLevelElement = document.getElementById('crit-level');
        this.critCostElement = document.getElementById('crit-cost');
        
        this.treeElement = document.getElementById('tree');
        this.axeElement = document.getElementById('axe');
    }
    
    bindEvents() {
        this.chopBtn.addEventListener('click', () => this.chopTree());
        this.upgradeDamageBtn.addEventListener('click', () => this.upgradeDamage());
        this.upgradeSpeedBtn.addEventListener('click', () => this.upgradeSpeed());
        this.upgradeCritBtn.addEventListener('click', () => this.upgradeCrit());
        
        document.addEventListener('keydown', (e) => {
            if (e.code === 'Space') {
                e.preventDefault();
                this.chopTree();
            }
        });
    }
    
    chopTree() {
        if (this.isChopping) return;
        
        this.isChopping = true;
        
        this.animateAxe();
        this.damageTree();
        this.updateHealthBar();
        
        if (this.treeHealth <= 0) {
            this.knockDownTree();
        }
        
        setTimeout(() => {
            this.isChopping = false;
        }, this.chopCooldown);
    }
    
    animateAxe() {
        this.axeElement.classList.add('chopping');
        this.treeElement.classList.add('shake');
        
        setTimeout(() => {
            this.axeElement.classList.remove('chopping');
            this.treeElement.classList.remove('shake');
        }, 150);
    }
    
    damageTree() {
        const isCritical = Math.random() < this.critChance;
        let damage = this.axeDamage;
        
        if (isCritical) {
            damage = Math.floor(damage * this.critMultiplier);
            this.animateCrit();
        }
        
        this.treeHealth -= damage;
        if (this.treeHealth < 0) this.treeHealth = 0;
    }
    
    animateCrit() {
        const critEffect = document.createElement('div');
        critEffect.textContent = '暴击!';
        critEffect.style.position = 'absolute';
        critEffect.style.color = '#FFD700';
        critEffect.style.fontSize = '2em';
        critEffect.style.fontWeight = 'bold';
        critEffect.style.textShadow = '2px 2px 4px rgba(0, 0, 0, 0.5)';
        critEffect.style.top = '200px';
        critEffect.style.left = '50%';
        critEffect.style.transform = 'translateX(-50%)';
        critEffect.style.zIndex = '100';
        critEffect.style.animation = 'floatUp 1s ease-out forwards';
        
        const style = document.createElement('style');
        style.textContent = `
            @keyframes floatUp {
                0% { opacity: 1; transform: translateX(-50%) translateY(0); }
                100% { opacity: 0; transform: translateX(-50%) translateY(-50px); }
            }
        `;
        document.head.appendChild(style);
        
        this.treeElement.parentNode.appendChild(critEffect);
        
        setTimeout(() => {
            critEffect.remove();
            style.remove();
        }, 1000);
    }
    
    updateHealthBar() {
        const healthPercentage = (this.treeHealth / this.maxTreeHealth) * 100;
        this.healthBarElement.style.width = `${healthPercentage}%`;
        this.healthTextElement.textContent = `${this.treeHealth}/${this.maxTreeHealth}`;
        
        if (healthPercentage > 60) {
            this.healthBarElement.style.backgroundColor = '#4CAF50';
        } else if (healthPercentage > 30) {
            this.healthBarElement.style.backgroundColor = '#FFC107';
        } else {
            this.healthBarElement.style.backgroundColor = '#F44336';
        }
    }
    
    knockDownTree() {
        this.treeElement.classList.add('falling');
        
        setTimeout(() => {
            this.collectWood();
            this.regrowTree();
        }, 1000);
    }
    
    collectWood() {
        const woodEarned = this.axeLevel * 5;
        this.wood += woodEarned;
        this.updateDisplay();
    }
    
    regrowTree() {
        this.treeElement.classList.remove('falling');
        this.treeElement.classList.add('regrowing');
        
        this.treeHealth = this.maxTreeHealth;
        this.updateHealthBar();
        
        setTimeout(() => {
            this.treeElement.classList.remove('regrowing');
        }, 500);
    }
    
    upgradeDamage() {
        const damageCost = this.getDamageCost();
        
        if (this.wood >= damageCost) {
            this.wood -= damageCost;
            this.damageLevel++;
            this.axeDamage = this.baseDamage + this.damageLevel - 1;
            this.updateDisplay();
        }
    }
    
    upgradeSpeed() {
        const speedCost = this.getSpeedCost();
        
        if (this.wood >= speedCost) {
            this.wood -= speedCost;
            this.speedLevel++;
            this.chopCooldown = Math.max(50, 300 - (this.speedLevel - 1) * 30);
            this.updateDisplay();
        }
    }
    
    upgradeCrit() {
        const critCost = this.getCritCost();
        
        if (this.wood >= critCost) {
            this.wood -= critCost;
            this.critLevel++;
            this.critChance = 0.05 * (this.critLevel - 1);
            this.updateDisplay();
        }
    }
    
    getDamageCost() {
        return this.damageLevel * 10;
    }
    
    getSpeedCost() {
        return this.speedLevel * 15;
    }
    
    getCritCost() {
        return this.critLevel * 20;
    }
    
    updateDisplay() {
        this.woodCountElement.textContent = this.wood;
        this.axeLevelElement.textContent = this.axeLevel;
        this.axeDamageElement.textContent = this.axeDamage;
        this.chopSpeedElement.textContent = `${this.chopCooldown}ms`;
        this.critChanceElement.textContent = `${Math.round(this.critChance * 100)}%`;
        
        this.damageLevelElement.textContent = this.damageLevel;
        this.speedLevelElement.textContent = this.speedLevel;
        this.critLevelElement.textContent = `${Math.round(this.critChance * 100)}%`;
        
        const damageCost = this.getDamageCost();
        const speedCost = this.getSpeedCost();
        const critCost = this.getCritCost();
        
        this.damageCostElement.textContent = damageCost;
        this.speedCostElement.textContent = speedCost;
        this.critCostElement.textContent = critCost;
        
        this.upgradeDamageBtn.disabled = this.wood < damageCost;
        this.upgradeSpeedBtn.disabled = this.wood < speedCost;
        this.upgradeCritBtn.disabled = this.wood < critCost;
    }
}

window.addEventListener('DOMContentLoaded', () => {
    new TreeGame();
});
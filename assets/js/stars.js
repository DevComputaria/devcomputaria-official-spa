export function initStars(app) {
    console.log('🌟 Initializing starfield...');
    const canvas = document.getElementById('starfield');
    if (!canvas) {
        console.error('❌ Canvas #starfield not found!');
        return;
    }
    console.log('✅ Canvas found:', canvas);

    const ctx = canvas.getContext('2d');
    let stars = [];
    const numStars = 2000;
    console.log(`Creating ${numStars} stars...`);
    let mouse = { x: -1000, y: -1000 };
    let lastMouse = { x: -1000, y: -1000 };
    let mouseVelocity = 0;

    class Star {
        constructor() {
            this.init();
        }

        init() {
            this.x = Math.random() * canvas.width;
            this.y = Math.random() * canvas.height;
            this.size = Math.random() * 1.5;
            this.opacity = Math.random();
            this.blink = 0.005 + Math.random() * 0.015;
            this.baseSize = this.size;
            this.vx = 0; // velocity X
            this.vy = 0; // velocity Y
        }

        draw() {
            // Decay velocity
            mouseVelocity *= 0.95;

            this.opacity += this.blink;
            if (this.opacity > 1 || this.opacity < 0.1) this.blink *= -1;

            let dx = mouse.x - this.x;
            let dy = mouse.y - this.y;
            let dist = Math.sqrt(dx * dx + dy * dy);

            // Physics: stars follow mouse when moving
            if (mouseVelocity > 2 && dist < 300) {
                let force = (1 - dist / 300) * mouseVelocity * 0.02;
                this.vx += (dx / dist) * force;
                this.vy += (dy / dist) * force;
            }

            // Apply velocity with damping
            this.vx *= 0.92;
            this.vy *= 0.92;
            this.x += this.vx;
            this.y += this.vy;

            // Keep stars in bounds
            if (this.x < 0) { this.x = 0; this.vx *= -0.5; }
            if (this.x > canvas.width) { this.x = canvas.width; this.vx *= -0.5; }
            if (this.y < 0) { this.y = 0; this.vy *= -0.5; }
            if (this.y > canvas.height) { this.y = canvas.height; this.vy *= -0.5; }

            // Increase size based on velocity and proximity
            let velocityFactor = Math.min(mouseVelocity / 20, 2);
            let proximityFactor = dist < 200 ? (1 - dist / 200) * 2 : 0;
            this.size = this.baseSize * (1 + velocityFactor + proximityFactor);

            // Draw star
            ctx.beginPath();
            ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2);
            ctx.fillStyle = `rgba(255, 255, 255, ${dist < 200 ? 1 : this.opacity})`;
            ctx.fill();

            // Draw connection lines with velocity-based distance
            let connectionDist = 150 + (mouseVelocity * 2);
            if (dist < connectionDist) {
                ctx.beginPath();
                ctx.moveTo(this.x, this.y);
                ctx.lineTo(mouse.x, mouse.y);
                let lineOpacity = 0.15 * (1 - dist / connectionDist) * (1 + velocityFactor);
                ctx.strokeStyle = `rgba(255,255,255,${lineOpacity})`;
                ctx.lineWidth = 1 + (velocityFactor * 0.5);
                ctx.stroke();
            }
        }
    }

    function resize() {
        canvas.width = window.innerWidth;
        canvas.height = window.innerHeight;
        // Reinitialize stars on resize
        stars = [];
        for (let i = 0; i < numStars; i++) stars.push(new Star());
    }

    window.addEventListener('resize', resize);
    resize();

    // Listen to mouse events from Elm via ports
    if (app.ports && app.ports.sendMouse) {
        app.ports.sendMouse.subscribe((coords) => {
            lastMouse.x = mouse.x;
            lastMouse.y = mouse.y;
            mouse.x = coords.x;
            mouse.y = coords.y;

            // Calculate mouse velocity
            let dx = mouse.x - lastMouse.x;
            let dy = mouse.y - lastMouse.y;
            mouseVelocity = Math.sqrt(dx * dx + dy * dy);
        });
    }

    // Fallback: listen to native mouse events
    window.addEventListener('mousemove', (e) => {
        lastMouse.x = mouse.x;
        lastMouse.y = mouse.y;
        mouse.x = e.clientX;
        mouse.y = e.clientY;

        // Calculate mouse velocity
        let dx = mouse.x - lastMouse.x;
        let dy = mouse.y - lastMouse.y;
        mouseVelocity = Math.sqrt(dx * dx + dy * dy);
    });

    // Click explosion effect
    window.addEventListener('click', (e) => {
        mouse.x = e.clientX;
        mouse.y = e.clientY;
        // Create explosion velocity
        mouseVelocity = 100; // Instant high velocity on click
    });

    function animate() {
        ctx.clearRect(0, 0, canvas.width, canvas.height);
        stars.forEach(s => s.draw());
        requestAnimationFrame(animate);
    }

    animate();
    console.log('✨ Starfield initialized successfully!');
}

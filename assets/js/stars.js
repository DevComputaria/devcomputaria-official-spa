export function initStars(app) {
    const canvas = document.getElementById('starfield');
    if (!canvas) return;

    const ctx = canvas.getContext('2d');
    let stars = [];
    const numStars = 1000;
    let mouse = { x: -1000, y: -1000 };

    function resize() {
        canvas.width = window.innerWidth;
        canvas.height = window.innerHeight;
    }

    window.addEventListener('resize', resize);
    resize();

    // Listen to mouse events from Elm via ports
    if (app.ports && app.ports.sendMouse) {
        app.ports.sendMouse.subscribe((coords) => {
            mouse.x = coords.x;
            mouse.y = coords.y;
        });
    }

    // Fallback: listen to native mouse events
    window.addEventListener('mousemove', (e) => {
        mouse.x = e.clientX;
        mouse.y = e.clientY;
    });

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
        }

        draw() {
            this.opacity += this.blink;
            if (this.opacity > 1 || this.opacity < 0.1) this.blink *= -1;

            let dx = mouse.x - this.x;
            let dy = mouse.y - this.y;
            let dist = Math.sqrt(dx * dx + dy * dy);

            ctx.beginPath();
            ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2);
            ctx.fillStyle = `rgba(255, 255, 255, ${dist < 150 ? 1 : this.opacity})`;
            ctx.fill();

            if (dist < 120) {
                ctx.beginPath();
                ctx.moveTo(this.x, this.y);
                ctx.lineTo(mouse.x, mouse.y);
                ctx.strokeStyle = `rgba(255,255,255,${0.12 * (1 - dist / 120)})`;
                ctx.stroke();
            }
        }
    }

    for (let i = 0; i < numStars; i++) stars.push(new Star());

    function animate() {
        ctx.clearRect(0, 0, canvas.width, canvas.height);
        stars.forEach(s => s.draw());
        requestAnimationFrame(animate);
    }

    animate();
}

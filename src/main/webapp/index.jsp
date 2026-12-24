
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Creative Space</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #101426;
    color: white;
}

/* Navigation */
nav {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 25px 8%;
}

.logo {
    font-size: 27px;
    font-weight: bold;
    color: #a78bfa;
}

nav a {
    color: white;
    text-decoration: none;
    margin-left: 25px;
}

nav a:hover {
    color: #a78bfa;
}

/* Main section */
.hero {
    min-height: 480px;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 30px;
    background:
    radial-gradient(circle at 20% 30%, #492c83, transparent 40%),
    radial-gradient(circle at 80% 70%, #164e72, transparent 40%);
}

.hero h1 {
    font-size: 55px;
    margin-bottom: 20px;
}

.hero h1 span {
    color: #a78bfa;
}

.hero p {
    color: #cbd5e1;
    max-width: 550px;
    line-height: 1.8;
    font-size: 17px;
}

.btn {
    margin-top: 25px;
    padding: 14px 30px;
    background: #a78bfa;
    color: #101426;
    border: none;
    border-radius: 30px;
    cursor: pointer;
    font-weight: bold;
    transition: 0.3s;
}

.btn:hover {
    background: white;
    transform: scale(1.08);
}

/* Cards */
.container {
    padding: 60px 8%;
}

.container h2 {
    text-align: center;
    font-size: 32px;
    margin-bottom: 35px;
}

.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 25px;
}

.card {
    background: #1d2540;
    padding: 35px 25px;
    border-radius: 15px;
    border: 1px solid #343d5b;
    transition: 0.3s;
}

.card:hover {
    transform: translateY(-10px);
    border-color: #a78bfa;
    box-shadow: 0 10px 30px #a78bfa22;
}

.card h3 {
    color: #a78bfa;
    margin-bottom: 15px;
}

.card p {
    color: #cbd5e1;
    line-height: 1.7;
}

/* Quote section */
.quote {
    text-align: center;
    padding: 50px 20px;
    background: #1d2540;
}

.quote h2 {
    margin-bottom: 20px;
    color: #a78bfa;
}

.quote p {
    font-size: 18px;
    color: #dbeafe;
    margin-bottom: 20px;
}

footer {
    text-align: center;
    padding: 25px;
    color: #94a3b8;
    border-top: 1px solid #343d5b;
}

@media(max-width: 600px) {
    nav {
        flex-direction: column;
        gap: 20px;
    }

    nav a {
        margin: 0 7px;
    }

    .hero h1 {
        font-size: 38px;
    }
}
</style>
</head>

<body>

<nav>
    <div class="logo">CreativeSpace</div>
    <div>
        <a href="#home">Home</a>
        <a href="#services">Services</a>
        <a href="#about">About</a>
    </div>
</nav>

<section class="hero" id="home">
    <h1>Explore Your <span>Creativity</span></h1>

    <p>
        Welcome to a world of ideas, innovation and inspiration.
        Discover something new and turn your imagination into reality.
    </p>

    <button class="btn" onclick="explore()">
        Explore Now
    </button>
</section>

<section class="container" id="services">
    <h2>What We Offer</h2>

    <div class="cards">

        <div class="card">
            <h3>Web Development</h3>
            <p>
                Create beautiful, responsive and modern websites
                using the latest technologies.
            </p>
        </div>

        <div class="card">
            <h3>Creative Design</h3>
            <p>
                Transform your ideas into attractive and
                memorable digital experiences.
            </p>
        </div>

        <div class="card">
            <h3>Technology</h3>
            <p>
                Explore modern technologies and discover
                innovative solutions.
            </p>
        </div>

    </div>
</section>

<section class="quote" id="about">
    <h2>Daily Inspiration</h2>

    <p id="message">
        Great things never come from comfort zones.
    </p>

    <button class="btn" onclick="changeQuote()">
        New Inspiration
    </button>
</section>

<footer>
    Copyright © 2026 CreativeSpace. All Rights Reserved.
</footer>

<script>
function explore() {
    document.getElementById("services")
        .scrollIntoView({ behavior: "smooth" });
}

const quotes = [
    "Great things never come from comfort zones.",
    "Believe in your ideas and make them happen.",
    "Every expert was once a beginner.",
    "Dream big, start small, act now.",
    "Success starts with a single step."
];

function changeQuote() {
    let random = Math.floor(Math.random() * quotes.length);

    document.getElementById("message").innerText =
        quotes[random];
}
</script>

</body>
</html>

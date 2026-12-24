
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Nexus</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #101827;
    color: white;
}

nav {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 25px 8%;
}

.logo {
    font-size: 28px;
    font-weight: bold;
    color: #38d9c5;
}

nav a {
    color: white;
    text-decoration: none;
    margin-left: 25px;
}

nav a:hover {
    color: #38d9c5;
}

.hero {
    min-height: 75vh;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    text-align: center;
    padding: 30px;
    background:
    radial-gradient(circle at top right, #164e63, transparent 40%),
    radial-gradient(circle at bottom left, #312e81, transparent 40%);
}

.hero h1 {
    font-size: 65px;
    margin-bottom: 20px;
}

.hero h1 span {
    color: #38d9c5;
}

.hero p {
    color: #cbd5e1;
    font-size: 18px;
    max-width: 550px;
    line-height: 1.8;
}

.btn {
    margin-top: 30px;
    padding: 14px 30px;
    border-radius: 30px;
    background: #38d9c5;
    color: #101827;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}

.btn:hover {
    background: white;
    transform: scale(1.08);
}

.about {
    padding: 60px 20px;
    text-align: center;
}

.about h2 {
    color: #38d9c5;
    font-size: 32px;
    margin-bottom: 20px;
}

.about p {
    color: #cbd5e1;
    line-height: 1.8;
}

footer {
    text-align: center;
    padding: 20px;
    color: #94a3b8;
    border-top: 1px solid #293548;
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
        font-size: 42px;
    }
}
</style>
</head>

<body>

<nav>
    <div class="logo">NEXUS</div>

    <div>
        <a href="#home">Home</a>
        <a href="#about">About</a>
        <a href="#contact">Contact</a>
    </div>
</nav>

<section class="hero" id="home">

    <h1>Welcome to <span>Nexus</span></h1>

    <p>
        Discover new possibilities, explore creative ideas
        and build something extraordinary.
        Your journey starts here.
    </p>

    <a href="#about" class="btn">Explore More</a>

</section>

<section class="about" id="about">

    <h2>About Nexus</h2>

    <p>
        Nexus is a place where innovation meets creativity.
        We believe in building meaningful experiences
        through technology and imagination.
    </p>

</section>

<footer id="contact">
    © 2026 Nexus. All Rights Reserved.
</footer>

</body>
</html>

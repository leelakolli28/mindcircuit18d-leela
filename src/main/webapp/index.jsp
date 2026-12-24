
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Web Platform</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #ffffff;
    padding: 30px;
}

.hero {
    width: 100%;
    min-height: 600px;
    background: #06234f;
    border-radius: 25px;
    display: flex;
    align-items: center;
    overflow: hidden;
    position: relative;
    padding: 60px;
}

/* Left Content */

.content {
    width: 38%;
    z-index: 5;
    padding-left: 25px;
}

.small-line {
    width: 170px;
    height: 3px;
    background: linear-gradient(90deg, #00b99c, #07518b);
    margin-bottom: 35px;
    position: relative;
}

.small-line::after {
    content: "";
    width: 7px;
    height: 7px;
    background: #00c6a5;
    border-radius: 50%;
    position: absolute;
    right: 0;
    top: -2px;
}

.content h1 {
    font-size: 48px;
    color: white;
    line-height: 1.15;
    margin-bottom: 22px;
}

.content p {
    font-size: 14px;
    color: #00a995;
    line-height: 1.7;
    max-width: 330px;
    margin-bottom: 30px;
}

.buttons {
    display: flex;
    align-items: center;
    gap: 25px;
}

.start-btn {
    padding: 13px 25px;
    border: none;
    border-radius: 30px;
    color: white;
    background: linear-gradient(100deg, #00b99c, #075d91);
    cursor: pointer;
    font-weight: bold;
}

.read-btn {
    color: #00b99c;
    text-decoration: none;
    font-weight: bold;
    font-size: 14px;
}

.start-btn:hover {
    transform: scale(1.08);
}

/* Decorative bottom line */

.bottom-line {
    width: 240px;
    height: 3px;
    background: linear-gradient(90deg, #00b99c, #07518b);
    margin-top: 35px;
    clip-path: polygon(0 40%, 58% 40%, 65% 0, 100% 0, 100% 100%, 64% 100%, 58% 60%, 0 60%);
}

/* Right artwork */

.art {
    position: absolute;
    right: 7%;
    top: 50%;
    transform: translateY(-50%);
    width: 53%;
    height: 400px;
    border: 2px solid #104475;
    display: grid;
    grid-template-columns: repeat(5, 1fr);
    grid-template-rows: repeat(5, 1fr);
    gap: 3px;
    overflow: hidden;
}

/* Geometric shapes */

.shape {
    background: #084b84;
    border: 1px solid #07528c;
    position: relative;
}

.shape:nth-child(1) {
    grid-column: 1;
    grid-row: 1 / 4;
    background: repeating-linear-gradient(
        90deg, #052b58, #052b58 10px, #07528c 12px
    );
}

.shape:nth-child(2) {
    grid-column: 2;
    grid-row: 1;
    background: #087e81;
}

.shape:nth-child(3) {
    grid-column: 3;
    grid-row: 1;
    background: #07366d;
}

.shape:nth-child(4) {
    grid-column: 4 / 6;
    grid-row: 1;
    background: linear-gradient(90deg, #07518b, #008c79);
}

.shape:nth-child(5) {
    grid-column: 2;
    grid-row: 2 / 4;
    background: #06457e;
}

.shape:nth-child(6) {
    grid-column: 3 / 5;
    grid-row: 2;
    background: #07518a;
}

.shape:nth-child(7) {
    grid-column: 5;
    grid-row: 2 / 4;
    background: #073366;
}

.shape:nth-child(8) {
    grid-column: 3;
    grid-row: 3;
    background: #07518a;
}

.shape:nth-child(9) {
    grid-column: 4;
    grid-row: 3;
    background: #062d5b;
}

.shape:nth-child(10) {
    grid-column: 1 / 3;
    grid-row: 4 / 6;
    background: #07518a;
}

.shape:nth-child(11) {
    grid-column: 3 / 5;
    grid-row: 4;
    background: #064078;
}

.shape:nth-child(12) {
    grid-column: 5;
    grid-row: 4 / 6;
    background: #062c5a;
}

.shape:nth-child(13) {
    grid-column: 3;
    grid-row: 5;
    background: #073568;
}

.shape:nth-child(14) {
    grid-column: 4;
    grid-row: 5;
    background: #07518a;
}

/* Circles */

.circle {
    position: absolute;
    border-radius: 50%;
    background: linear-gradient(135deg, #00a991, #00d18b);
    z-index: 3;
}

.circle-one {
    width: 55px;
    height: 55px;
    top: 5%;
    left: 14%;
}

.circle-two {
    width: 100px;
    height: 100px;
    top: 20%;
    left: 63%;
    background: linear-gradient(135deg, #008b9d, #8de65c);
}

.circle-three {
    width: 22px;
    height: 22px;
    bottom: 8%;
    left: 48%;
}

.circle-four {
    width: 80px;
    height: 80px;
    bottom: 0;
    right: 0;
    background: linear-gradient(135deg, #008b9d, #00b68d);
}

/* Horizontal lines */

.art-line {
    position: absolute;
    height: 4px;
    background: linear-gradient(90deg, #087e8c, #00ad92);
    z-index: 2;
}

.line-one {
    width: 38%;
    top: 34%;
    left: 16%;
}

.line-two {
    width: 45%;
    top: 67%;
    left: 16%;
}

.line-three {
    width: 35%;
    top: 48%;
    right: 0;
}

footer {
    text-align: center;
    padding: 25px;
    color: #7d8795;
    font-size: 13px;
}

/* Responsive design */

@media(max-width: 850px) {
    .hero {
        flex-direction: column;
        align-items: flex-start;
        padding: 45px 25px;
    }

    .content {
        width: 100%;
        padding-left: 0;
    }

    .content h1 {
        font-size: 40px;
    }

    .art {
        position: relative;
        top: auto;
        right: auto;
        transform: none;
        width: 100%;
        height: 300px;
        margin-top: 50px;
    }
}

@media(max-width: 500px) {
    body {
        padding: 10px;
    }

    .hero {
        padding: 35px 20px;
    }

    .content h1 {
        font-size: 35px;
    }

    .art {
        height: 230px;
    }
}
</style>
</head>

<body>

<section class="hero">

    <div class="content">

        <div class="small-line"></div>

        <h1>
            WEB<br>
            platform
        </h1>

        <p>
            Lorem ipsum dolor sit amet, consectetur
            adipiscing elit, sed diam nonummy nibh
            euismod tincidunt.
        </p>

        <div class="buttons">

            <button class="start-btn" onclick="getStarted()">
                Get started
            </button>

            <a href="#about" class="read-btn">
                Read more
            </a>

        </div>

        <div class="bottom-line"></div>

    </div>

    <div class="art">

        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>

        <div class="circle circle-one"></div>
        <div class="circle circle-two"></div>
        <div class="circle circle-three"></div>
        <div class="circle circle-four"></div>

        <div class="art-line line-one"></div>
        <div class="art-line line-two"></div>
        <div class="art-line line-three"></div>

    </div>

</section>

<footer id="about">
    Welcome to our Web Platform
</footer>

<script>
function getStarted() {
    alert("Welcome to Web Platform!");
}
</script>

</body>
</html>

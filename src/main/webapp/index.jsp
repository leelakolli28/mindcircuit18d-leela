
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Moon & Sun - Leela ❤️ Chandrateja</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    height: 100vh;
    display: flex;
    overflow: hidden;
    font-family: 'Segoe UI', sans-serif;
}

.container {
    display: flex;
    width: 100%;
    height: 100vh;
}

/* MOON SIDE */
.moon-side {
    width: 50%;
    background: linear-gradient(160deg, #020024, #090979, #000000);
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    position: relative;
    overflow: hidden;
}

.moon {
    width: 150px;
    height: 150px;
    background: #fff9d6;
    border-radius: 50%;
    box-shadow: 0 0 35px #fff, 0 0 90px #a8c8ff;
    margin-bottom: 35px;
    animation: moonGlow 3s infinite alternate;
}

.moon-side h1 {
    color: #fff;
    font-size: 55px;
    letter-spacing: 5px;
    text-shadow: 0 0 20px #9dcaff;
}

/* SUN SIDE */
.sun-side {
    width: 50%;
    background: linear-gradient(160deg, #ff512f, #f09819, #7c1900);
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    position: relative;
    overflow: hidden;
}

.sun {
    width: 150px;
    height: 150px;
    background: #ffec70;
    border-radius: 50%;
    box-shadow: 0 0 40px #fff700,
                0 0 90px #ff9800,
                0 0 150px #ff4500;
    margin-bottom: 35px;
    animation: sunGlow 3s infinite alternate;
}

.sun-side h1 {
    color: white;
    font-size: 45px;
    letter-spacing: 3px;
    text-shadow: 0 0 20px #ffe082;
}

/* STARS */
.star {
    position: absolute;
    color: white;
    animation: twinkle 2s infinite alternate;
}

@keyframes twinkle {
    from { opacity: 0.2; transform: scale(0.7); }
    to { opacity: 1; transform: scale(1.3); }
}

@keyframes moonGlow {
    from { box-shadow: 0 0 30px #fff; }
    to { box-shadow: 0 0 100px #a8caff; }
}

@keyframes sunGlow {
    from { box-shadow: 0 0 40px #ffeb3b; }
    to { box-shadow: 0 0 150px #ff4500; }
}

.heart {
    position: absolute;
    bottom: 35px;
    font-size: 30px;
    animation: float 3s infinite ease-in-out;
}

@keyframes float {
    0%, 100% { transform: translateY(0); }
    50% { transform: translateY(-20px); }
}

@media(max-width: 600px) {
    .moon, .sun {
        width: 90px;
        height: 90px;
    }
    .moon-side h1 { font-size: 30px; }
    .sun-side h1 { font-size: 25px; }
}
</style>
</head>

<body>

<div class="container">

    <!-- MOON -->
    <div class="moon-side">
        <span class="star" style="top:10%;left:20%">✦</span>
        <span class="star" style="top:25%;right:15%">✧</span>
        <span class="star" style="bottom:20%;left:15%">✦</span>
        <span class="star" style="top:60%;right:20%">✧</span>

        <div class="moon"></div>
        <h1>LEELA</h1>
        <div class="heart">🌙</div>
    </div>

    <!-- SUN -->
    <div class="sun-side">
        <span class="star" style="top:15%;left:15%">✦</span>
        <span class="star" style="top:25%;right:20%">✧</span>
        <span class="star" style="bottom:20%;right:15%">✦</span>

        <div class="sun"></div>
        <h1>CHANDRATEJA</h1>
        <div class="heart">☀️</div>
    </div>

</div>

</body>
</html>

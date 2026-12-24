
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Smart Dashboard</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #141e30, #243b55);
            color: white;
            min-height: 100vh;
            padding: 30px;
            transition: 0.4s;
        }

        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 40px;
        }

        h1 {
            color: #00e5ff;
        }

        button {
            padding: 10px 18px;
            border: none;
            border-radius: 20px;
            cursor: pointer;
            background: #00e5ff;
            color: #111;
            font-weight: bold;
        }

        .clock {
            text-align: center;
            margin: 50px 0;
        }

        #time {
            font-size: 65px;
            font-weight: bold;
            color: #00e5ff;
        }

        #date {
            margin-top: 10px;
            color: #ddd;
        }

        .container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
            gap: 25px;
        }

        .card {
            background: rgba(255,255,255,0.1);
            padding: 30px;
            border-radius: 20px;
            text-align: center;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.15);
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-10px);
            background: rgba(0,229,255,0.15);
        }

        .card h2 {
            margin-bottom: 15px;
            color: #00e5ff;
        }

        .card p {
            line-height: 1.6;
        }

        input {
            padding: 10px;
            border-radius: 10px;
            border: none;
            width: 100%;
            margin: 15px 0;
        }

        ul {
            list-style: none;
            text-align: left;
        }

        li {
            padding: 8px;
            border-bottom: 1px solid #ffffff33;
            cursor: pointer;
        }

        .done {
            text-decoration: line-through;
            opacity: 0.5;
        }

        footer {
            text-align: center;
            margin-top: 50px;
            color: #aaa;
        }

        body.light {
            background: linear-gradient(135deg, #dbeafe, #fce7f3);
            color: #222;
        }

        body.light .card {
            background: rgba(255,255,255,0.7);
        }

        body.light #date {
            color: #333;
        }

        @media(max-width: 600px) {
            #time {
                font-size: 42px;
            }
        }
    </style>
</head>

<body>

<header>
    <h1>My Dashboard ✨</h1>
    <button onclick="toggleTheme()">Change Theme 🌙</button>
</header>

<section class="clock">
    <h2>Welcome Back, Friend!</h2>
    <div id="time">00:00:00</div>
    <p id="date"></p>
</section>

<section class="container">

    <div class="card">
        <h2>🚀 My Goals</h2>
        <p>Learn Java</p>
        <p>Practice Spring Boot</p>
        <p>Master DevOps</p>
    </div>

    <div class="card">
        <h2>📝 My Tasks</h2>
        <input type="text" id="taskInput"
               placeholder="Enter your task">
        <button onclick="addTask()">Add Task</button>
        <ul id="taskList"></ul>
    </div>

    <div class="card">
        <h2>💡 Motivation</h2>
        <p id="quote">
            Believe in yourself. Every small step matters!
        </p>
        <br>
        <button onclick="newQuote()">New Quote</button>
    </div>

</section>

<footer>
    Made with ❤️ using HTML, CSS & JavaScript
</footer>

<script>
    function updateClock() {
        const now = new Date();

        document.getElementById("time")
            .innerText = now.toLocaleTimeString();

        document.getElementById("date")
            .innerText = now.toDateString();
    }

    setInterval(updateClock, 1000);
    updateClock();

    function toggleTheme() {
        document.body.classList.toggle("light");
    }

    function addTask() {
        const input = document.getElementById("taskInput");
        const task = input.value.trim();

        if (task === "") {
            alert("Please enter a task!");
            return;
        }

        const li = document.createElement("li");
        li.innerText = "☐ " + task;

        li.onclick = function() {
            li.classList.toggle("done");
        };

        document.getElementById("taskList").appendChild(li);
        input.value = "";
    }

    const quotes = [
        "Dream big and work hard!",
        "Never stop learning!",
        "Small progress is still progress!",
        "Your future depends on what you do today!",
        "Consistency is the key to success!"
    ];

    function newQuote() {
        const random = Math.floor(Math.random() * quotes.length);
        document.getElementById("quote").innerText = quotes[random];
    }
</script>

</body>
</html>

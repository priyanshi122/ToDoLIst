<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>To-Do List Chatbot</title>
    <style>
    /* Global Styles */
    * {
        box-sizing: border-box;
    }
    body {
        font-family: "Poppins", Arial, sans-serif;
        background: linear-gradient(135deg, #ece9e6, #ffffff);
        margin: 0;
        display: flex;
        flex-direction: column;
        min-height: 100vh; /* ensures footer stays at bottom */
    }

    main {
        flex: 1; /* takes remaining height between navbar and footer */
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px 0;
    }

    /* Chat Container */
    .chat-container {
        max-width: 700px;
        width: 90%;
        height: 100%; /* takes available height from main */
        max-height: calc(100vh - 180px); 
        /* Leaves space for navbar + footer, adjust if needed */
        background: #ffffff;
        border-radius: 16px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        display: flex;
        flex-direction: column;
        overflow: hidden;
    }

    .chat-header {
        background: #4A90E2;
        color: white;
        padding: 18px;
        text-align: center;
        font-weight: 600;
        font-size: 22px;
        letter-spacing: 0.5px;
    }

    /* Chat Box */
    .chat-box {
        flex: 1;
        padding: 20px;
        overflow-y: auto;
        background: #f8f9fb;
        display: flex;
        flex-direction: column;
        gap: 12px;
        scroll-behavior: smooth;
        font-size: 15px;
    }

    .message {
        padding: 12px 16px;
        border-radius: 14px;
        max-width: 70%;
        line-height: 1.5;
        word-wrap: break-word;
    }

    .user {
        align-self: flex-end;
        background: #DCF8C6;
        color: #000;
        border-top-right-radius: 2px;
    }

    .bot {
        align-self: flex-start;
        background: #e6e6e6;
        color: #333;
        border-top-left-radius: 2px;
    }

    /* Input Area */
    .input-area {
        display: flex;
        border-top: 1px solid #ddd;
        padding: 14px;
        background: #fff;
    }

    .input-area input[type="text"] {
        flex: 1;
        padding: 12px 16px;
        border: 1px solid #ccc;
        border-radius: 25px;
        outline: none;
        font-size: 15px;
        transition: 0.2s;
    }

    .input-area input[type="text"]:focus {
        border-color: #4A90E2;
        box-shadow: 0 0 8px rgba(74,144,226,0.3);
    }

    .send-btn {
        margin-left: 12px;
        background: #4A90E2;
        border: none;
        color: white;
        border-radius: 50%;
        width: 50px;
        height: 50px;
        cursor: pointer;
        font-size: 20px;
        transition: 0.3s;
    }

    .send-btn:hover {
        background: #357ABD;
    }

    /* ✨ Responsive for mobile */
    @media (max-width: 600px) {
        .chat-container {
            width: 95%;
            max-height: calc(100vh - 150px);
            margin: 0 auto;
        }

        .chat-header {
            font-size: 18px;
            padding: 14px;
        }

        .send-btn {
            width: 45px;
            height: 45px;
            font-size: 18px;
        }

        .input-area input[type="text"] {
            font-size: 14px;
        }
    }
</style>

    <script>
        function sendMessage() {
            var userQuestion = document.getElementById("userQuestion").value.trim();
            if (userQuestion === "") return;

            var chatBox = document.getElementById("chatBox");
            chatBox.innerHTML += "<div class='message user'><b>You:</b> " + userQuestion + "</div>";

            var xhr = new XMLHttpRequest();
            xhr.open("POST", "<%=request.getContextPath()%>/ChatBot", true);
            xhr.setRequestHeader("Content-type", "application/x-www-form-urlencoded");
            xhr.onreadystatechange = function() {
                if (xhr.readyState == 4 && xhr.status == 200) {
                    var botAnswer = xhr.responseText;
                    chatBox.innerHTML += "<div class='message bot'><b>Bot:</b> " + botAnswer + "</div>";
                    chatBox.scrollTop = chatBox.scrollHeight;
                }
            };
            xhr.send("userQuestion=" + encodeURIComponent(userQuestion));
            document.getElementById("userQuestion").value = "";
        }

        function checkEnter(event) {
            if (event.key === "Enter") sendMessage();
        }
    </script>
</head>

<body style="display:flex;flex-direction:column;min-height:100vh;margin:0;">
    <%@ include file="navbar.jsp" %>

    <main class="flex-grow-1">
        <div class="chat-container">
            <div class="chat-header">Chatbot</div>
            <div id="chatBox" class="chat-box"></div>

            <div class="input-area">
                <input type="text" id="userQuestion" placeholder="Type your question..." onkeypress="checkEnter(event)" />
                <button class="send-btn" onclick="sendMessage()">➤</button>
            </div>
        </div>
    </main>

    <%@ include file="footer.jsp" %>
</body>

</html>

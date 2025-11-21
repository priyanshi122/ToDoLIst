<footer class="bg-dark text-white mt-auto py-3 shadow-top">
    <div class="container">
        <div class="row align-items-start">

            <!-- Left Column: About Us -->
            <div class="col-lg-6 mb-3 mb-lg-0">
                <h5 class="fw-bold text-info mb-2">About Us</h5>
                <p class="text-white mb-1">
                    We are a team passionate about building efficient and user-friendly web applications. 
                    Our goal is to help users manage their tasks easily and effectively.
                </p>
                <p class="text-white mb-1">
                    Our mission is to continuously improve our platform by incorporating feedback from users, 
                    ensuring a seamless and productive experience for everyone.
                </p>
            </div>

            <!-- Right Column: Team Members -->
            <div class="col-lg-6">
                <h5 class="fw-bold text-info mb-2 text-lg-end text-center">Our Team</h5>
                <div class="d-flex flex-wrap gap-3 justify-content-lg-end justify-content-center">
                    
                    <!-- Team Member 1 -->
                    <div class="text-center">
                        <img src="iamges/priyanshi.jpg" alt="Priyanshi" class="rounded-circle mb-1 team-img">
                        <p class="mb-0 text-white fw-semibold small">Priyanshi Katiyare</p>
                        <p class="very-small mb-0" style="color:#cccccc;">Frontend Developer</p>
                    </div>

                    <!-- Team Member 2 -->
                    <div class="text-center">
                        <img src="iamges/Aayushi.jpg" alt="Aayushi" class="rounded-circle mb-1 team-img">
                        <p class="mb-0 text-white fw-semibold small">Aayushi Gohil</p>
                        <p class="very-small mb-0" style="color:#cccccc;">Backend Developer</p>
                    </div>

                    <!-- Team Member 3 -->
                    <div class="text-center">
                        <img src="iamges/Sanjana_1.jpg" alt="Sanjana" class="rounded-circle mb-1 team-img">
                        <p class="mb-0 text-white fw-semibold small">Sanjana Jivani</p>
                        <p class="very-small mb-0" style="color:#cccccc;">UI/UX Designer</p>
                    </div>

                </div>
            </div>
        </div>

        <!-- Divider -->
        <hr class="my-3 border-secondary">

        <!-- Footer Links -->
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-center">
            <ul class="list-inline mb-1 mb-md-0 text-center text-md-start">
                <li class="list-inline-item"><a href="home.jsp" class="text-white text-decoration-none footer-link">Home</a></li>
                <li class="list-inline-item"><a href=list class="text-white text-decoration-none footer-link">Dashboard</a></li>
                <li class="list-inline-item"><a href="chatbot.jsp" class="text-white text-decoration-none footer-link">Chatbot</a></li>
            </ul>
            <p class="very-small mb-0 text-center text-md-end" style="color:#cccccc;">&copy; 2025 To-Do Dashboard. All rights reserved.</p>
        </div>
    </div>
</footer>

<style>
    .shadow-top {
        box-shadow: 0 -4px 10px rgba(0,0,0,0.15);
    }

    .footer-link:hover {
        color: #22d3ee;
        text-decoration: underline;
        transition: 0.3s;
    }

    .team-img {
        width: 75px;
        height: 75px;
        object-fit: cover;
        border: 2px solid #22d3ee;
        transition: transform 0.3s, box-shadow 0.3s;
    }

    .team-img:hover {
        transform: scale(1.1);
        box-shadow: 0 5px 10px rgba(34, 211, 238, 0.4);
    }

    .very-small {
        font-size: 0.7rem;
    }

    footer p {
        margin-bottom: 0.2rem;
    }

    footer hr {
        border-top: 1px solid rgba(255, 255, 255, 0.2);
    }
</style>

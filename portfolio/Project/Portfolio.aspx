<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Portfolio.aspx.cs" Inherits="PortfolioWebsite.Portfolio" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nahian Zarif - CSE Student Portfolio</title>
    <script src="https://kit.fontawesome.com/1db4c2f1e0.js" crossorigin="anonymous"></script>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            line-height: 1.6;
            color: #333;
            background: #f8f9ff;
            overflow-x: hidden;
        }

        /* Navigation Styles */
        .navbar {
            position: fixed;
            top: 0;
            width: 100%;
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(10px);
            z-index: 1000;
            padding: 1rem 5%;
            transition: all 0.3s ease;
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
        }

        .nav-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            max-width: 1200px;
            margin: 0 auto;
        }

        .logo {
            font-size: 1.8rem;
            font-weight: 700;
            color: #2c3e50;
            text-decoration: none;
        }

        .nav-links {
            display: flex;
            list-style: none;
            gap: 2rem;
        }

        .nav-links a {
            text-decoration: none;
            color: #333;
            font-weight: 500;
            transition: color 0.3s ease;
            position: relative;
        }

        .nav-links a:hover {
            color: #3498db;
        }

        .nav-links a::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: -5px;
            left: 0;
            background: #3498db;
            transition: width 0.3s ease;
        }

        .nav-links a:hover::after {
            width: 100%;
        }

        .btn-primary {
            background: linear-gradient(45deg, #3498db, #2c3e50);
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 25px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(52, 152, 219, 0.4);
        }

        /* Hero Section */
        .hero {
            min-height: 100vh;
            display: flex;
            align-items: center;
            padding: 0 5%;
            background: linear-gradient(135deg, #3498db 0%, #2c3e50 100%);
            position: relative;
            overflow: hidden;
        }

        .hero::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="50" cy="50" r="2" fill="rgba(255,255,255,0.1)"/></svg>') repeat;
            animation: float 20s linear infinite;
        }

        @keyframes float {
            0% { transform: translate(-50%, -50%) rotate(0deg); }
            100% { transform: translate(-50%, -50%) rotate(360deg); }
        }

        .hero-container {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 3rem;
            align-items: center;
            position: relative;
            z-index: 2;
        }

        .hero-content h3 {
            color: rgba(255, 255, 255, 0.9);
            font-size: 1.2rem;
            margin-bottom: 0.5rem;
            animation: slideInLeft 1s ease;
        }

        .hero-content h1 {
            color: white;
            font-size: 3.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            animation: slideInLeft 1s ease 0.2s both;
            background: linear-gradient(45deg, #fff, #f0f8ff);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .hero-content p {
            color: rgba(255, 255, 255, 0.8);
            font-size: 1.1rem;
            margin-bottom: 2rem;
            animation: slideInLeft 1s ease 0.4s both;
            line-height: 1.6;
        }

        .hero-image {
            text-align: center;
            animation: slideInRight 1s ease 0.6s both;
        }

        .hero-image img {
            max-width: 100%;
            height: auto;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
            transition: transform 0.3s ease;
        }

        .hero-image img:hover {
            transform: scale(1.05);
        }

        @keyframes slideInLeft {
            from { opacity: 0; transform: translateX(-50px); }
            to { opacity: 1; transform: translateX(0); }
        }

        @keyframes slideInRight {
            from { opacity: 0; transform: translateX(50px); }
            to { opacity: 1; transform: translateX(0); }
        }

        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Section Styles */
        .section {
            padding: 5rem 5%;
            background: white;
        }

        .section:nth-child(even) {
            background: #f8f9ff;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .section-title {
            text-align: center;
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: #333;
            position: relative;
        }

        .section-title::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background: linear-gradient(45deg, #3498db, #2c3e50);
            border-radius: 2px;
        }

        .section-description {
            text-align: center;
            font-size: 1.1rem;
            color: #666;
            max-width: 600px;
            margin: 0 auto 3rem;
            line-height: 1.6;
        }

        /* About Section */
        .about-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 3rem;
            margin-top: 3rem;
        }

        .about-info {
            background: white;
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }

        .about-info:hover {
            transform: translateY(-5px);
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 1.5rem;
        }

        .info-item {
            text-align: center;
            padding: 1.5rem;
            background: #f8f9ff;
            border-radius: 10px;
        }

        .info-title {
            font-weight: 600;
            color: #3498db;
            margin-bottom: 0.5rem;
        }

        /* Skills Section */
        .skills-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            margin-top: 3rem;
        }

        .skill-card {
            background: white;
            padding: 2rem;
            border-radius: 20px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .skill-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(45deg, rgba(52, 152, 219, 0.1), rgba(44, 62, 80, 0.1));
            transition: left 0.3s ease;
        }

        .skill-card:hover::before {
            left: 0;
        }

        .skill-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
        }

        .skill-icon {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            margin: 0 auto 1rem;
            background: linear-gradient(45deg, #3498db, #2c3e50);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            color: white;
        }

        .skill-title {
            font-size: 1.3rem;
            font-weight: 600;
            margin-bottom: 1rem;
            color: #333;
        }

        .skill-description {
            color: #666;
            line-height: 1.6;
        }

        /* Resume Section */
        .resume-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 3rem;
            margin-top: 3rem;
        }

        .resume-column h3 {
            font-size: 1.8rem;
            font-weight: 600;
            margin-bottom: 2rem;
            color: #333;
            position: relative;
        }

        .resume-item {
            background: white;
            padding: 2rem;
            border-radius: 15px;
            margin-bottom: 2rem;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            border-left: 4px solid #3498db;
            transition: transform 0.3s ease;
        }

        .resume-item:hover {
            transform: translateX(5px);
        }

        .resume-item h4 {
            font-size: 1.2rem;
            font-weight: 600;
            color: #333;
            margin-bottom: 0.5rem;
        }

        .resume-item h5 {
            color: #3498db;
            font-weight: 500;
            margin-bottom: 1rem;
        }

        .resume-item p {
            color: #666;
            line-height: 1.6;
        }

        /* Contact Section */
        .contact-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 3rem;
            margin-top: 3rem;
        }

        .contact-info {
            background: linear-gradient(45deg, #3498db, #2c3e50);
            padding: 3rem 2rem;
            border-radius: 20px;
            color: white;
        }

        .social-links {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
        }

        .social-links a {
            display: inline-flex;
            width: 50px;
            height: 50px;
            background: rgba(255,255,255,0.2);
            border-radius: 50%;
            align-items: center;
            justify-content: center;
            color: white;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .social-links a:hover {
            background: white;
            color: #3498db;
            transform: translateY(-3px);
        }

        .contact-form {
            background: white;
            padding: 2rem;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: #333;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #eee;
            border-radius: 10px;
            font-size: 1rem;
            transition: border-color 0.3s ease;
            font-family: inherit;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #3498db;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 120px;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .hero-container,
            .about-grid,
            .resume-grid,
            .contact-grid {
                grid-template-columns: 1fr;
                gap: 2rem;
            }

            .hero-content h1 {
                font-size: 2.5rem;
            }

            .nav-links {
                display: none;
            }

            .skills-grid {
                grid-template-columns: 1fr;
            }
        }

        /* Loading Animation */
        .loading {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, #3498db 0%, #2c3e50 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 9999;
            opacity: 1;
            transition: opacity 0.5s ease;
        }

        .loading.hidden {
            opacity: 0;
            pointer-events: none;
        }

        .spinner {
            width: 50px;
            height: 50px;
            border: 5px solid rgba(255,255,255,0.3);
            border-top: 5px solid white;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .animate-on-scroll {
            opacity: 0;
            transform: translateY(30px);
            transition: all 0.6s ease;
        }

        .animate-on-scroll.animated {
            opacity: 1;
            transform: translateY(0);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Loading Screen -->
        <div class="loading" id="loading">
            <div class="spinner"></div>
        </div>

        <!-- Navigation -->
        <nav class="navbar">
            <div class="nav-container">
                <a href="#" class="logo">Nahian <span style="color: #3498db;">Zarif</span></a>
                <ul class="nav-links">
                    <li><a href="#home">Home</a></li>
                    <li><a href="#about">About</a></li>
                    <li><a href="#projects">Projects</a></li>
                    <li><a href="#resume">Resume</a></li>
                    <li><a href="#contact">Contact</a></li>
                </ul>
                <asp:Button ID="btnProposal" runat="server" Text="🎓 Hire Me" CssClass="btn-primary" OnClick="btnProposal_Click" />
            </div>
        </nav>

        <!-- Hero Section -->
        <section id="home" class="hero">
            <div class="hero-container">
                <div class="hero-content">
                    <h3>Hi, I am</h3>
                    <h1><asp:Label ID="lblName" runat="server"></asp:Label></h1>
                    <p><asp:Label ID="lblDescription" runat="server"></asp:Label></p>
                    <asp:Button ID="btnDownloadCV" runat="server" Text="📄 Download CV" CssClass="btn-primary" OnClick="btnDownloadCV_Click" />
                </div>
                <div class="hero-image">
                    <asp:Image ID="imgProfile" runat="server" AlternateText="Profile Picture" />
                </div>
            </div>
        </section>

        <!-- About Section -->
        <section id="about" class="section animate-on-scroll">
            <div class="container">
                <h3 class="section-title">About Me</h3>
                <p class="section-description"><asp:Label ID="lblAboutMe" runat="server"></asp:Label></p>
                
                <div class="about-grid">
                    <div class="about-info">
                        <h4 style="margin-bottom: 1.5rem; color: #3498db;">Personal Information</h4>
                        <div class="info-grid">
                            <div class="info-item">
                                <p class="info-title">Name</p>
                                <p><asp:Label ID="lblPersonalName" runat="server"></asp:Label></p>
                            </div>
                            <div class="info-item">
                                <p class="info-title">Email</p>
                                <p><asp:Label ID="lblEmail" runat="server"></asp:Label></p>
                            </div>
                            <div class="info-item">
                                <p class="info-title">Specialty</p>
                                <p><asp:Label ID="lblSpecialty" runat="server"></asp:Label></p>
                            </div>
                            <div class="info-item">
                                <p class="info-title">Location</p>
                                <p><asp:Label ID="lblLocation" runat="server"></asp:Label></p>
                            </div>
                        </div>
                    </div>
                    <div class="about-info">
                        <h4 style="margin-bottom: 1.5rem; color: #3498db;">Academic Overview</h4>
                        <div style="space-y: 1rem;">
                            <p><strong>Year:</strong> <asp:Label ID="lblAge" runat="server"></asp:Label></p>
                            <p><strong>CGPA:</strong> <asp:Label ID="lblExperience" runat="server"></asp:Label></p>
                            <p><strong>Projects:</strong> <asp:Label ID="lblProjects" runat="server"></asp:Label></p>
                            <p><strong>Status:</strong> <asp:Label ID="lblAvailability" runat="server"></asp:Label></p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Skills Section -->
        <section id="projects" class="section animate-on-scroll">
            <div class="container">
                <h3 class="section-title">Technical Skills & Projects</h3>
                <p class="section-description">Here are my core technical competencies and project experience</p>
                
                <div class="skills-grid">
                    <asp:Repeater ID="rptSkills" runat="server">
                        <ItemTemplate>
                            <div class="skill-card">
                                <div class="skill-icon">
                                    <i class="<%# Eval("Icon") %>"></i>
                                </div>
                                <h4 class="skill-title"><%# Eval("Title") %></h4>
                                <p class="skill-description"><%# Eval("Description") %></p>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </section>

        <!-- Resume Section -->
        <section id="resume" class="section animate-on-scroll">
            <div class="container">
                <h3 class="section-title">My Resume Summary</h3>
                <p class="section-description">A comprehensive overview of my educational background and life experiences</p>
                
                <div class="resume-grid">
                    <div class="resume-column">
                        <h3>📚 My Education</h3>
                        <asp:Repeater ID="rptEducation" runat="server">
                            <ItemTemplate>
                                <div class="resume-item">
                                    <h4><%# Eval("Title") %></h4>
                                    <h5><%# Eval("Institution") %> / <%# Eval("Year") %></h5>
                                    <p><%# Eval("Description") %></p>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                    
                    <div class="resume-column">
                        <h3>💼 My Experience</h3>
                        <asp:Repeater ID="rptExperience" runat="server">
                            <ItemTemplate>
                                <div class="resume-item">
                                    <h4><%# Eval("Title") %></h4>
                                    <h5><%# Eval("Duration") %></h5>
                                    <p><%# Eval("Description") %></p>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
                
                <div style="text-align: center; margin-top: 3rem;">
                    <asp:Button ID="btnMarryMe" runat="server" Text="📄 View Complete Resume" CssClass="btn-primary" OnClick="btnMarryMe_Click" style="font-size: 1.2rem; padding: 15px 40px;" />
                </div>
            </div>
        </section>

        <!-- Contact Section -->
        <section id="contact" class="section animate-on-scroll">
            <div class="container">
                <h3 class="section-title">Get In Touch</h3>
                <p class="section-description">Let's connect and discuss opportunities in technology and software development</p>
                
                <div class="contact-grid">
                    <div class="contact-info">
                        <h4 style="font-size: 1.5rem; margin-bottom: 1rem;">Professional Contact</h4>
                        <p style="margin-bottom: 2rem; opacity: 0.9;">I'm always open to discussing new opportunities, collaborations, and projects in software development and technology.</p>
                        
                        <div class="social-links">
                            <a href="#" title="Facebook"><i class="fab fa-facebook-f"></i></a>
                            <a href="#" title="Instagram"><i class="fab fa-instagram"></i></a>
                            <a href="#" title="Twitter"><i class="fab fa-twitter"></i></a>
                            <a href="#" title="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
                        </div>
                    </div>
                    
                    <div class="contact-form">
                        <div class="form-group">
                            <label>Your Name</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter your full name"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label>Your Email</label>
                            <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" placeholder="Enter your email address"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label>Message</label>
                            <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5" CssClass="form-control" placeholder="Write your message here..."></asp:TextBox>
                        </div>
                        <asp:Button ID="btnSubmit" runat="server" Text="Send Message" CssClass="btn-primary" OnClick="btnSubmit_Click" style="width: 100%;" />
                        
                        <asp:Label ID="lblMessage" runat="server" CssClass="message" Visible="false"></asp:Label>
                    </div>
                </div>
            </div>
        </section>
    </form>

    <script>
        // Loading screen
        window.addEventListener('load', function () {
            setTimeout(function () {
                document.getElementById('loading').classList.add('hidden');
            }, 1000);
        });

        // Smooth scrolling
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            });
        });

        // Scroll animations
        const animateOnScroll = () => {
            const elements = document.querySelectorAll('.animate-on-scroll');
            const windowHeight = window.innerHeight;

            elements.forEach(element => {
                const elementTop = element.getBoundingClientRect().top;
                const elementVisible = 150;

                if (elementTop < windowHeight - elementVisible) {
                    element.classList.add('animated');
                }
            });
        };

        window.addEventListener('scroll', animateOnScroll);
        animateOnScroll(); // Run once on load

        // Navbar scroll effect
        window.addEventListener('scroll', function () {
            const navbar = document.querySelector('.navbar');
            if (window.scrollY > 100) {
                navbar.style.background = 'rgba(255, 255, 255, 0.98)';
                navbar.style.boxShadow = '0 2px 30px rgba(0,0,0,0.15)';
            } else {
                navbar.style.background = 'rgba(255, 255, 255, 0.95)';
                navbar.style.boxShadow = '0 2px 20px rgba(0,0,0,0.1)';
            }
        });

        // Add some interactive effects
        document.querySelectorAll('.skill-card').forEach(card => {
            card.addEventListener('mouseenter', function () {
                this.style.transform = 'translateY(-10px) scale(1.02)';
            });

            card.addEventListener('mouseleave', function () {
                this.style.transform = 'translateY(0) scale(1)';
            });
        });
    </script>
</body>
</html>
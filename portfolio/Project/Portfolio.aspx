



<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Portfolio.aspx.cs" Inherits="PortfolioWebsite.Portfolio" %>
<%--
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
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            line-height: 1.6;
            color: #e0e0e0;
            background: #0a0a0a;
            overflow-x: hidden;
        }

        /* Navigation Styles */
        .navbar {
            position: fixed;
            top: 0;
            width: 100%;
            background: rgba(20, 20, 20, 0.95);
            backdrop-filter: blur(10px);
            z-index: 1000;
            padding: 1rem 5%;
            transition: all 0.3s ease;
            box-shadow: 0 2px 20px rgba(0,0,0,0.5);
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
            color: #ffffff;
            text-decoration: none;
        }

        .nav-links {
            display: flex;
            list-style: none;
            gap: 2rem;
        }

        .nav-links a {
            text-decoration: none;
            color: #e0e0e0;
            font-weight: 500;
            transition: color 0.3s ease;
            position: relative;
            padding: 0.5rem 1rem;
            border-radius: 25px;
        }

        .nav-links a:hover {
            color: #00d4ff;
            background: rgba(0, 212, 255, 0.1);
        }

        /* Admin Controls */
        .admin-login-btn {
            position: fixed;
            bottom: 30px;
            left: 30px;
            background: linear-gradient(45deg, #00d4ff, #0099cc);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 25px;
            cursor: pointer;
            font-size: 0.9rem;
            z-index: 1001;
            transition: all 0.3s ease;
        }

        .admin-login-btn:hover {
            transform: scale(1.05);
        }

        .admin-controls {
            display: none;
            position: fixed;
            bottom: 30px;
            right: 30px;
            z-index: 1000;
        }

        .admin-fab {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            background: linear-gradient(45deg, #00d4ff, #0099cc);
            border: none;
            color: white;
            font-size: 1.5rem;
            cursor: pointer;
            box-shadow: 0 8px 25px rgba(0, 212, 255, 0.4);
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .admin-fab:hover {
            transform: scale(1.1);
            box-shadow: 0 12px 35px rgba(0, 212, 255, 0.6);
        }

        /* Hero Section */
        .hero {
            min-height: 100vh;
            display: flex;
            align-items: center;
            padding: 0 5%;
            background: linear-gradient(135deg, #1a1a1a 0%, #2d2d2d 100%);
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
            background: radial-gradient(circle at 30% 70%, rgba(0, 212, 255, 0.1) 0%, transparent 50%), 
                        radial-gradient(circle at 70% 30%, rgba(255, 107, 107, 0.1) 0%, transparent 50%);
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
            color: #00d4ff;
            font-size: 1.2rem;
            margin-bottom: 0.5rem;
            animation: slideInLeft 1s ease;
        }

        .hero-content h1 {
            color: #ffffff;
            font-size: 3.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            animation: slideInLeft 1s ease 0.2s both;
            background: linear-gradient(45deg, #fff, #00d4ff);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .hero-content p {
            color: rgba(224, 224, 224, 0.8);
            font-size: 1.1rem;
            margin-bottom: 2rem;
            animation: slideInLeft 1s ease 0.4s both;
            line-height: 1.6;
        }

        /* GitHub-style circular profile image */
        .hero-image {
            text-align: center;
            animation: slideInRight 1s ease 0.6s both;
        }

        .hero-image img {
            width: 300px;
            height: 300px;
            border-radius: 50%;
            object-fit: cover;
            object-position: center;
            box-shadow: 0 20px 40px rgba(0,0,0,0.5);
            transition: transform 0.3s ease;
            border: 4px solid rgba(0, 212, 255, 0.3);
        }

        .hero-image img:hover {
            transform: scale(1.05);
            border-color: rgba(0, 212, 255, 0.6);
        }

        @keyframes slideInLeft {
            from { opacity: 0; transform: translateX(-50px); }
            to { opacity: 1; transform: translateX(0); }
        }

        @keyframes slideInRight {
            from { opacity: 0; transform: translateX(50px); }
            to { opacity: 1; transform: translateX(0); }
        }

        /* Section Styles */
        .section {
            padding: 5rem 5%;
            background: #111111;
        }

        .section:nth-child(even) {
            background: #1a1a1a;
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
            color: #ffffff;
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
            background: linear-gradient(45deg, #00d4ff, #0099cc);
            border-radius: 2px;
        }

        .section-description {
            text-align: center;
            font-size: 1.1rem;
            color: #b0b0b0;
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
            background: #1f1f1f;
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            transition: transform 0.3s ease;
            border: 1px solid rgba(0, 212, 255, 0.1);
        }

        .about-info:hover {
            transform: translateY(-5px);
            border: 1px solid rgba(0, 212, 255, 0.3);
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 1.5rem;
        }

        .info-item {
            text-align: center;
            padding: 1.5rem;
            background: rgba(0, 212, 255, 0.05);
            border-radius: 10px;
            border: 1px solid rgba(0, 212, 255, 0.1);
        }

        .info-title {
            font-weight: 600;
            color: #00d4ff;
            margin-bottom: 0.5rem;
        }

        /* Skills Section */
        .skills-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
            margin-top: 3rem;
        }

        .skill-card {
            background: #1f1f1f;
            padding: 2rem;
            border-radius: 20px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            border: 1px solid rgba(0, 212, 255, 0.1);
        }

        .skill-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(45deg, rgba(0, 212, 255, 0.1), rgba(255, 107, 107, 0.05));
            transition: left 0.3s ease;
        }

        .skill-card:hover::before {
            left: 0;
        }

        .skill-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.4);
            border: 1px solid rgba(0, 212, 255, 0.3);
        }

        .skill-icon {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            margin: 0 auto 1rem;
            background: linear-gradient(45deg, #00d4ff, #0099cc);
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
            color: #ffffff;
            position: relative;
            z-index: 1;
        }

        .skill-description {
            color: #b0b0b0;
            line-height: 1.6;
            position: relative;
            z-index: 1;
        }

        /* Work/Experience Section */
        .work-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 2rem;
            margin-top: 3rem;
        }

        .work-card {
            background: #1f1f1f;
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            transition: all 0.3s ease;
            border: 1px solid rgba(0, 212, 255, 0.1);
            position: relative;
            overflow: hidden;
        }

        .work-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(45deg, rgba(0, 212, 255, 0.05), rgba(255, 107, 107, 0.02));
            transition: left 0.3s ease;
        }

        .work-card:hover::before {
            left: 0;
        }

        .work-card:hover {
            transform: translateY(-5px);
            border: 1px solid rgba(0, 212, 255, 0.3);
        }

        .work-title {
            font-size: 1.4rem;
            font-weight: 600;
            color: #00d4ff;
            margin-bottom: 0.5rem;
            position: relative;
            z-index: 1;
        }

        .work-duration {
            color: #ffffff;
            font-weight: 500;
            margin-bottom: 1rem;
            position: relative;
            z-index: 1;
        }

        .work-description {
            color: #b0b0b0;
            line-height: 1.6;
            position: relative;
            z-index: 1;
        }

        /* Contact Section */
        .contact-form {
            max-width: 600px;
            margin: 0 auto;
            background: #1f1f1f;
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            border: 1px solid rgba(0, 212, 255, 0.1);
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            color: #00d4ff;
            font-weight: 600;
            margin-bottom: 0.5rem;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 1rem;
            border: 2px solid rgba(0, 212, 255, 0.2);
            border-radius: 10px;
            background: #2a2a2a;
            color: #ffffff;
            font-family: 'Poppins', sans-serif;
            transition: border-color 0.3s ease;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #00d4ff;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 120px;
        }

        .btn-submit {
            background: linear-gradient(45deg, #00d4ff, #0099cc);
            color: white;
            border: none;
            padding: 1rem 2rem;
            border-radius: 25px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            width: 100%;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(0, 212, 255, 0.4);
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .hero-container {
                grid-template-columns: 1fr;
                text-align: center;
            }

            .hero-content h1 {
                font-size: 2.5rem;
            }

            .about-grid {
                grid-template-columns: 1fr;
            }

            .info-grid {
                grid-template-columns: 1fr;
            }

            .skills-grid {
                grid-template-columns: 1fr;
            }

            .work-grid {
                grid-template-columns: 1fr;
            }

            .nav-links {
                display: none;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navigation -->
        <nav class="navbar">
            <div class="nav-container">
                <a href="#" class="logo">Nahian Zarif</a>
                <ul class="nav-links">
                    <li><a href="#home">Home</a></li>
                    <li><a href="#about">About</a></li>
                    <li><a href="#skills">Skills</a></li>
                    <li><a href="#education">Education</a></li>
                    <li><a href="#experience">Experience</a></li>
                    <li><a href="#contact">Contact</a></li>
                </ul>
            </div>
        </nav>

        <!-- Admin Login Button -->
        <asp:Button ID="btnAdminLogin" runat="server" Text="Admin" CssClass="admin-login-btn" OnClick="btnAdminLogin_Click" />

        <!-- Admin Controls -->
        <div class="admin-controls" id="adminControls">
            <button type="button" class="admin-fab" onclick="showAddItemDialog()">
                <i class="fas fa-plus"></i>
            </button>
        </div>

        <!-- Hero Section -->
        <section class="hero" id="home">
            <div class="hero-container">
                <div class="hero-content">
                    <h3>Hello, I'm</h3>
                    <h1><asp:Label ID="lblName" runat="server"></asp:Label></h1>
                    <p><asp:Label ID="lblDescription" runat="server"></asp:Label></p>
                </div>
                <div class="hero-image">
                    <asp:Image ID="imgProfile" runat="server" alt="Nahian Zarif" />
                </div>
            </div>
        </section>

        <!-- About Section -->
        <section class="section" id="about">
            <div class="container">
                <h2 class="section-title">About Me</h2>
                <p class="section-description">
                    <asp:Label ID="lblAboutMe" runat="server"></asp:Label>
                </p>
                <div class="about-grid">
                    <div class="about-info">
                        <h3 style="color: #00d4ff; margin-bottom: 1.5rem; text-align: center;">Personal Information</h3>
                        <div class="info-grid">
                            <div class="info-item">
                                <div class="info-title">Name</div>
                                <asp:Label ID="lblPersonalName" runat="server"></asp:Label>
                            </div>
                            <div class="info-item">
                                <div class="info-title">Email</div>
                                <asp:Label ID="lblEmail" runat="server"></asp:Label>
                            </div>
                            <div class="info-item">
                                <div class="info-title">Specialty</div>
                                <asp:Label ID="lblSpecialty" runat="server"></asp:Label>
                            </div>
                            <div class="info-item">
                                <div class="info-title">Location</div>
                                <asp:Label ID="lblLocation" runat="server"></asp:Label>
                            </div>
                        </div>
                    </div>
                    <div class="about-info">
                        <h3 style="color: #00d4ff; margin-bottom: 1.5rem; text-align: center;">Academic & Professional</h3>
                        <div class="info-grid">
                            <div class="info-item">
                                <div class="info-title">Year</div>
                                <asp:Label ID="lblAge" runat="server"></asp:Label>
                            </div>
                            <div class="info-item">
                                <div class="info-title">CGPA</div>
                                <asp:Label ID="lblExperience" runat="server"></asp:Label>
                            </div>
                            <div class="info-item">
                                <div class="info-title">Projects</div>
                                <asp:Label ID="lblProjects" runat="server"></asp:Label>
                            </div>
                            <div class="info-item">
                                <div class="info-title">Status</div>
                                <asp:Label ID="lblAvailability" runat="server"></asp:Label>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Skills Section -->
        <section class="section" id="skills">
            <div class="container">
                <h2 class="section-title">My Skills</h2>
                <p class="section-description">Technologies and tools I work with</p>
                <div class="skills-grid">
                    <asp:Repeater ID="rptSkills" runat="server">
                        <ItemTemplate>
                            <div class="skill-card">
                                <div class="skill-icon">
                                    <i class="<%# Eval("Icon") %>"></i>
                                </div>
                                <h3 class="skill-title"><%# Eval("Title") %></h3>
                                <p class="skill-description"><%# Eval("Description") %></p>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </section>

        <!-- Education Section -->
        <section class="section" id="education">
            <div class="container">
                <h2 class="section-title">Education</h2>
                <p class="section-description">My educational journey</p>
                <div class="work-grid">
                    <asp:Repeater ID="rptEducation" runat="server">
                        <ItemTemplate>
                            <div class="work-card">
                                <h3 class="work-title"><%# Eval("Title") %></h3>
                                <p class="work-duration"><%# Eval("Institution") %> | <%# Eval("Year") %></p>
                                <p class="work-description"><%# Eval("Description") %></p>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </section>

        <!-- Experience Section -->
        <section class="section" id="experience">
            <div class="container">
                <h2 class="section-title">Experience</h2>
                <p class="section-description">My professional experience and projects</p>
                <div class="work-grid">
                    <asp:Repeater ID="rptExperience" runat="server">
                        <ItemTemplate>
                            <div class="work-card">
                                <h3 class="work-title"><%# Eval("Title") %></h3>
                                <p class="work-duration"><%# Eval("Duration") %></p>
                                <p class="work-description"><%# Eval("Description") %></p>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </section>

        <!-- Contact Section -->
        <section class="section" id="contact">
            <div class="container">
                <h2 class="section-title">Get In Touch</h2>
                <p class="section-description">Feel free to reach out for collaborations or just a friendly hello</p>
                <div class="contact-form">
                    <div class="form-group">
                        <label for="txtName">Your Name</label>
                        <asp:TextBox ID="txtName" runat="server" placeholder="Enter your name"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtEmail">Your Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" placeholder="Enter your email"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtMessage">Message</label>
                        <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" placeholder="Write your message here..."></asp:TextBox>
                    </div>
                    <asp:Button ID="btnSubmit" runat="server" Text="Send Message" CssClass="btn-submit" OnClick="btnSubmit_Click" />
                </div>
            </div>
        </section>
    </form>

    <!-- Admin JavaScript -->
    <script>
        // Check if admin is already authenticated
        document.addEventListener('DOMContentLoaded', function() {
            if (sessionStorage.getItem('adminAuthenticated') === 'true') {
                document.querySelector('.admin-controls').style.display = 'block';
            }
        });

        function showAddItemDialog() {
            Swal.fire({
                title: 'Add New Item',
                text: 'What would you like to add?',
                icon: 'question',
                background: '#1f1f1f',
                color: '#ffffff',
                showCancelButton: true,
                confirmButtonColor: '#00d4ff',
                cancelButtonColor: '#666666',
                confirmButtonText: 'Choose Category',
                showDenyButton: true,
                denyButtonText: 'Cancel',
                html: `
                    <div style="margin: 20px 0;">
                        <button onclick="addSkill()" class="swal-category-btn" style="background: #00d4ff; color: white; border: none; padding: 10px 20px; margin: 5px; border-radius: 20px; cursor: pointer;">Add Skill</button><br>
                        <button onclick="addEducation()" class="swal-category-btn" style="background: #00d4ff; color: white; border: none; padding: 10px 20px; margin: 5px; border-radius: 20px; cursor: pointer;">Add Education</button><br>
                        <button onclick="addExperience()" class="swal-category-btn" style="background: #00d4ff; color: white; border: none; padding: 10px 20px; margin: 5px; border-radius: 20px; cursor: pointer;">Add Experience</button>
                    </div>
                `,
                showConfirmButton: false
            });
        }

        function addSkill() {
            Swal.close();
            Swal.fire({
                title: 'Add New Skill',
                background: '#1f1f1f',
                color: '#ffffff',
                confirmButtonColor: '#00d4ff',
                html: `
                    <div style="text-align: left;">
                        <label style="color: #00d4ff; margin-bottom: 5px; display: block; margin-top: 15px;">Institution:</label>
                        <input id="eduInstitution" class="swal2-input" placeholder="University Name" style="background: #2a2a2a; color: white; border: 1px solid #00d4ff;">
                        <label style="color: #00d4ff; margin-bottom: 5px; display: block; margin-top: 15px;">Year:</label>
                        <input id="eduYear" class="swal2-input" placeholder="2021-2025" style="background: #2a2a2a; color: white; border: 1px solid #00d4ff;">
                        <label style="color: #00d4ff; margin-bottom: 5px; display: block; margin-top: 15px;">Description:</label>
                        <textarea id="eduDescription" class="swal2-textarea" placeholder="Describe your education..." style="background: #2a2a2a; color: white; border: 1px solid #00d4ff; min-height: 80px;"></textarea>
                    </div>
                `,
                focusConfirm: false,
                preConfirm: () => {
                    const title = document.getElementById('eduTitle').value;
                    const institution = document.getElementById('eduInstitution').value;
                    const year = document.getElementById('eduYear').value;
                    const description = document.getElementById('eduDescription').value;
                    
                    if (!title || !institution || !year || !description) {
                        Swal.showValidationMessage('Please fill in all fields');
                        return false;
                    }
                    
                    return { title, institution, year, description };
                }
            }).then((result) => {
                if (result.isConfirmed) {
                    saveEducation(result.value.title, result.value.institution, result.value.year, result.value.description);
                }
            });
        }

        function addExperience() {
            Swal.close();
            Swal.fire({
                title: 'Add New Experience',
                background: '#1f1f1f',
                color: '#ffffff',
                confirmButtonColor: '#00d4ff',
                html: `
                    <div style="text-align: left;">
                        <label style="color: #00d4ff; margin-bottom: 5px; display: block;">Job Title/Position:</label>
                        <input id="expTitle" class="swal2-input" placeholder="Full Stack Developer" style="background: #2a2a2a; color: white; border: 1px solid #00d4ff;">
                        <label style="color: #00d4ff; margin-bottom: 5px; display: block; margin-top: 15px;">Duration:</label>
                        <input id="expDuration" class="swal2-input" placeholder="2023 - Present" style="background: #2a2a2a; color: white; border: 1px solid #00d4ff;">
                        <label style="color: #00d4ff; margin-bottom: 5px; display: block; margin-top: 15px;">Description:</label>
                        <textarea id="expDescription" class="swal2-textarea" placeholder="Describe your experience..." style="background: #2a2a2a; color: white; border: 1px solid #00d4ff; min-height: 80px;"></textarea>
                    </div>
                `,
                focusConfirm: false,
                preConfirm: () => {
                    const title = document.getElementById('expTitle').value;
                    const duration = document.getElementById('expDuration').value;
                    const description = document.getElementById('expDescription').value;
                    
                    if (!title || !duration || !description) {
                        Swal.showValidationMessage('Please fill in all fields');
                        return false;
                    }
                    
                    return { title, duration, description };
                }
            }).then((result) => {
                if (result.isConfirmed) {
                    saveExperience(result.value.title, result.value.duration, result.value.description);
                }
            });
        }

        // AJAX functions to save data
        function saveSkill(icon, title, description) {
            $.ajax({
                type: "POST",
                url: "Portfolio.aspx/AddSkill",
                data: JSON.stringify({ icon: icon, title: title, description: description }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function(response) {
                    if (response.d === "Success") {
                        Swal.fire({
                            icon: 'success',
                            title: 'Success!',
                            text: 'Skill added successfully!',
                            background: '#1f1f1f',
                            color: '#ffffff',
                            confirmButtonColor: '#00d4ff'
                        }).then(() => {
                            location.reload();
                        });
                    } else {
                        Swal.fire({
                            icon: 'error',
                            title: 'Error!',
                            text: response.d,
                            background: '#1f1f1f',
                            color: '#ffffff',
                            confirmButtonColor: '#00d4ff'
                        });
                    }
                },
                error: function() {
                    Swal.fire({
                        icon: 'error',
                        title: 'Error!',
                        text: 'Failed to add skill. Please try again.',
                        background: '#1f1f1f',
                        color: '#ffffff',
                        confirmButtonColor: '#00d4ff'
                    });
                }
            });
        }

        function saveEducation(title, institution, year, description) {
            $.ajax({
                type: "POST",
                url: "Portfolio.aspx/AddEducation",
                data: JSON.stringify({ title: title, institution: institution, year: year, description: description }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function(response) {
                    if (response.d === "Success") {
                        Swal.fire({
                            icon: 'success',
                            title: 'Success!',
                            text: 'Education added successfully!',
                            background: '#1f1f1f',
                            color: '#ffffff',
                            confirmButtonColor: '#00d4ff'
                        }).then(() => {
                            location.reload();
                        });
                    } else {
                        Swal.fire({
                            icon: 'error',
                            title: 'Error!',
                            text: response.d,
                            background: '#1f1f1f',
                            color: '#ffffff',
                            confirmButtonColor: '#00d4ff'
                        });
                    }
                },
                error: function() {
                    Swal.fire({
                        icon: 'error',
                        title: 'Error!',
                        text: 'Failed to add education. Please try again.',
                        background: '#1f1f1f',
                        color: '#ffffff',
                        confirmButtonColor: '#00d4ff'
                    });
                }
            });
        }

        function saveExperience(title, duration, description) {
            $.ajax({
                type: "POST",
                url: "Portfolio.aspx/AddExperience",
                data: JSON.stringify({ title: title, duration: duration, description: description }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function(response) {
                    if (response.d === "Success") {
                        Swal.fire({
                            icon: 'success',
                            title: 'Success!',
                            text: 'Experience added successfully!',
                            background: '#1f1f1f',
                            color: '#ffffff',
                            confirmButtonColor: '#00d4ff'
                        }).then(() => {
                            location.reload();
                        });
                    } else {
                        Swal.fire({
                            icon: 'error',
                            title: 'Error!',
                            text: response.d,
                            background: '#1f1f1f',
                            color: '#ffffff',
                            confirmButtonColor: '#00d4ff'
                        });
                    }
                },
                error: function() {
                    Swal.fire({
                        icon: 'error',
                        title: 'Error!',
                        text: 'Failed to add experience. Please try again.',
                        background: '#1f1f1f',
                        color: '#ffffff',
                        confirmButtonColor: '#00d4ff'
                    });
                }
            });
        }

        // Smooth scrolling for navigation links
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

        // Navbar scroll effect
        window.addEventListener('scroll', function() {
            const navbar = document.querySelector('.navbar');
            if (window.scrollY > 50) {
                navbar.style.background = 'rgba(10, 10, 10, 0.95)';
            } else {
                navbar.style.background = 'rgba(20, 20, 20, 0.95)';
            }
        });
    </script>

    <!-- jQuery for AJAX -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
</body>
</html>="color: #00d4ff; margin-bottom: 5px; display: block;">Icon Class (FontAwesome):</label>
                        <input id="skillIcon" class="swal2-input" placeholder="fas fa-code" style="background: #2a2a2a; color: white; border: 1px solid #00d4ff;">
                        <label style="color: #00d4ff; margin-bottom: 5px; display: block; margin-top: 15px;">Title:</label>
                        <input id="skillTitle" class="swal2-input" placeholder="Programming Languages" style="background: #2a2a2a; color: white; border: 1px solid #00d4ff;">
                        <label style="color: #00d4ff; margin-bottom: 5px; display: block; margin-top: 15px;">Description:</label>
                        <textarea id="skillDescription" class="swal2-textarea" placeholder="Describe this skill..." style="background: #2a2a2a; color: white; border: 1px solid #00d4ff; min-height: 80px;"></textarea>
                    </div>
                `,
                focusConfirm: false,
                preConfirm: () => {
                    const icon = document.getElementById('skillIcon').value;
                    const title = document.getElementById('skillTitle').value;
                    const description = document.getElementById('skillDescription').value;
                    
                    if (!icon || !title || !description) {
                        Swal.showValidationMessage('Please fill in all fields');
                        return false;
                    }
                    
                    return { icon, title, description };
                }
            }).then((result) => {
                if (result.isConfirmed) {
                    saveSkill(result.value.icon, result.value.title, result.value.description);
                }
            });
        }

        function addEducation() {
            Swal.close();
            Swal.fire({
                title: 'Add New Education',
                background: '#1f1f1f',
                color: '#ffffff',
                confirmButtonColor: '#00d4ff',
                html: `
                    <div style="text-align: left;">
                        <label style="color: #00d4ff; margin-bottom: 5px; display: block;">Degree/Title:</label>
                        <input id="eduTitle" class="swal2-input" placeholder="B.Sc. in Computer Science" style="background: #2a2a2a; color: white; border: 1px solid #00d4ff;">
                        <label style


--%>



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
            color: #e0e0e0;
            background: #0a0a0a;
            overflow-x: hidden;
        }

        /* Navigation Styles */
        .navbar {
            position: fixed;
            top: 0;
            width: 100%;
            background: rgba(20, 20, 20, 0.95);
            backdrop-filter: blur(10px);
            z-index: 1000;
            padding: 1rem 5%;
            transition: all 0.3s ease;
            box-shadow: 0 2px 20px rgba(0,0,0,0.5);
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
            color: #ffffff;
            text-decoration: none;
        }

        .nav-links {
            display: flex;
            list-style: none;
            gap: 2rem;
        }

        .nav-links a {
            text-decoration: none;
            color: #e0e0e0;
            font-weight: 500;
            transition: color 0.3s ease;
            position: relative;
            padding: 0.5rem 1rem;
            border-radius: 25px;
        }

        .nav-links a:hover {
            color: #00d4ff;
            background: rgba(0, 212, 255, 0.1);
        }

        .nav-links a::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: 0;
            left: 50%;
            background: #00d4ff;
            transition: all 0.3s ease;
            transform: translateX(-50%);
        }

        .nav-links a:hover::after {
            width: 80%;
        }

        .btn-primary {
            background: linear-gradient(45deg, #00d4ff, #0099cc);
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
            box-shadow: 0 10px 25px rgba(0, 212, 255, 0.4);
        }

        .btn-admin {
            background: linear-gradient(45deg, #ff6b6b, #ee5a52);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 20px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-left: 1rem;
        }

        .btn-admin:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(255, 107, 107, 0.4);
        }

        /* Hero Section */
        .hero {
            min-height: 100vh;
            display: flex;
            align-items: center;
            padding: 0 5%;
            background: linear-gradient(135deg, #1a1a1a 0%, #2d2d2d 100%);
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
            background: radial-gradient(circle at 30% 70%, rgba(0, 212, 255, 0.1) 0%, transparent 50%), 
                        radial-gradient(circle at 70% 30%, rgba(255, 107, 107, 0.1) 0%, transparent 50%);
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
            color: #00d4ff;
            font-size: 1.2rem;
            margin-bottom: 0.5rem;
            animation: slideInLeft 1s ease;
        }

        .hero-content h1 {
            color: #ffffff;
            font-size: 3.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            animation: slideInLeft 1s ease 0.2s both;
            background: linear-gradient(45deg, #fff, #00d4ff);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .hero-content p {
            color: rgba(224, 224, 224, 0.8);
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
            box-shadow: 0 20px 40px rgba(0,0,0,0.5);
            transition: transform 0.3s ease;
            border: 3px solid rgba(0, 212, 255, 0.3);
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
            background: #111111;
        }

        .section:nth-child(even) {
            background: #1a1a1a;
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
            color: #ffffff;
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
            background: linear-gradient(45deg, #00d4ff, #0099cc);
            border-radius: 2px;
        }

        .section-description {
            text-align: center;
            font-size: 1.1rem;
            color: #b0b0b0;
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
            background: #1f1f1f;
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            transition: transform 0.3s ease;
            border: 1px solid rgba(0, 212, 255, 0.1);
        }

        .about-info:hover {
            transform: translateY(-5px);
            border: 1px solid rgba(0, 212, 255, 0.3);
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 1.5rem;
        }

        .info-item {
            text-align: center;
            padding: 1.5rem;
            background: rgba(0, 212, 255, 0.05);
            border-radius: 10px;
            border: 1px solid rgba(0, 212, 255, 0.1);
        }

        .info-title {
            font-weight: 600;
            color: #00d4ff;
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
            background: #1f1f1f;
            padding: 2rem;
            border-radius: 20px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            border: 1px solid rgba(0, 212, 255, 0.1);
        }

        .skill-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(45deg, rgba(0, 212, 255, 0.1), rgba(255, 107, 107, 0.05));
            transition: left 0.3s ease;
        }

        .skill-card:hover::before {
            left: 0;
        }

        .skill-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.4);
            border: 1px solid rgba(0, 212, 255, 0.3);
        }

        .skill-icon {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            margin: 0 auto 1rem;
            background: linear-gradient(45deg, #00d4ff, #0099cc);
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
            color: #ffffff;
        }

        .skill-description {
            color: #b0b0b0;
            line-height: 1.6;
        }

        /* Work/Experience Section */
        .work-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
            margin-top: 3rem;
        }

        .work-card {
            background: #1f1f1f;
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            transition: all 0.3s ease;
            border: 1px solid rgba(0, 212, 255, 0.1);
            position: relative;
            overflow: hidden;
        }

        .work-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(45deg, #00d4ff, #ff6b6b);
        }

        .work-card:hover {
            transform: translateY(-5px);
            border: 1px solid rgba(0, 212, 255, 0.3);
        }

        .work-title {
            font-size: 1.4rem;
            font-weight: 600;
            color: #ffffff;
            margin-bottom: 0.5rem;
        }

        .work-company {
            color: #00d4ff;
            font-weight: 500;
            margin-bottom: 1rem;
        }

        .work-description {
            color: #b0b0b0;
            line-height: 1.6;
        }

        /* Education Section */
        .education-timeline {
            position: relative;
            margin-top: 3rem;
        }

        .education-timeline::before {
            content: '';
            position: absolute;
            left: 50%;
            top: 0;
            bottom: 0;
            width: 2px;
            background: linear-gradient(to bottom, #00d4ff, #ff6b6b);
            transform: translateX(-50%);
        }

        .education-item {
            position: relative;
            margin-bottom: 3rem;
            width: 45%;
        }

        .education-item:nth-child(odd) {
            left: 0;
            text-align: right;
        }

        .education-item:nth-child(even) {
            left: 55%;
            text-align: left;
        }

        .education-content {
            background: #1f1f1f;
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            border: 1px solid rgba(0, 212, 255, 0.1);
            position: relative;
        }

        .education-content::before {
            content: '';
            position: absolute;
            top: 50%;
            width: 0;
            height: 0;
            border: 15px solid transparent;
        }

        .education-item:nth-child(odd) .education-content::before {
            right: -30px;
            border-left-color: #1f1f1f;
            transform: translateY(-50%);
        }

        .education-item:nth-child(even) .education-content::before {
            left: -30px;
            border-right-color: #1f1f1f;
            transform: translateY(-50%);
        }

        .education-year {
            position: absolute;
            left: 50%;
            top: 50%;
            transform: translate(-50%, -50%);
            background: #00d4ff;
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-weight: 600;
            z-index: 10;
        }

        .education-degree {
            font-size: 1.3rem;
            font-weight: 600;
            color: #ffffff;
            margin-bottom: 0.5rem;
        }

        .education-school {
            color: #00d4ff;
            font-weight: 500;
            margin-bottom: 1rem;
        }

        .education-desc {
            color: #b0b0b0;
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
            background: linear-gradient(45deg, #1f1f1f, #2d2d2d);
            padding: 3rem 2rem;
            border-radius: 20px;
            color: white;
            border: 1px solid rgba(0, 212, 255, 0.1);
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
            background: rgba(0, 212, 255, 0.1);
            border-radius: 50%;
            align-items: center;
            justify-content: center;
            color: #00d4ff;
            text-decoration: none;
            transition: all 0.3s ease;
            border: 1px solid rgba(0, 212, 255, 0.2);
        }

        .social-links a:hover {
            background: #00d4ff;
            color: white;
            transform: translateY(-3px);
        }

        .contact-form {
            background: #1f1f1f;
            padding: 2rem;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            border: 1px solid rgba(0, 212, 255, 0.1);
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: #ffffff;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid rgba(0, 212, 255, 0.2);
            border-radius: 10px;
            font-size: 1rem;
            transition: border-color 0.3s ease;
            font-family: inherit;
            background: rgba(0, 0, 0, 0.3);
            color: #ffffff;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #00d4ff;
            box-shadow: 0 0 10px rgba(0, 212, 255, 0.2);
        }

        .form-group textarea {
            resize: vertical;
            min-height: 120px;
        }

        /* Admin Section */
        .admin-panel {
            background: #1a1a1a;
            border: 2px solid rgba(255, 107, 107, 0.3);
            border-radius: 15px;
            padding: 2rem;
            margin-top: 2rem;
        }

        .admin-title {
            color: #ff6b6b;
            font-size: 1.5rem;
            margin-bottom: 1rem;
            text-align: center;
        }

        .admin-buttons {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
        }

        .admin-btn {
            background: linear-gradient(45deg, #ff6b6b, #ee5a52);
            color: white;
            border: none;
            padding: 15px 25px;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .admin-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(255, 107, 107, 0.4);
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .hero-container,
            .about-grid,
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

            .skills-grid,
            .work-grid {
                grid-template-columns: 1fr;
            }

            .education-timeline::before {
                left: 30px;
            }

            .education-item {
                width: auto;
                left: 60px !important;
                text-align: left !important;
            }

            .education-content::before {
                left: -30px !important;
                border-right-color: #1f1f1f !important;
                border-left-color: transparent !important;
            }

            .education-year {
                left: 30px;
                transform: translateY(-50%);
            }
        }

        /* Loading Animation */
        .loading {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, #0a0a0a 0%, #1a1a1a 100%);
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
            border: 5px solid rgba(0, 212, 255, 0.3);
            border-top: 5px solid #00d4ff;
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

        /* Message Styles */
        .alert {
            padding: 15px;
            margin-top: 15px;
            border-radius: 10px;
            font-weight: 500;
            text-align: center;
        }

        .alert-success {
            background-color: rgba(0, 212, 255, 0.2);
            color: #00d4ff;
            border: 1px solid rgba(0, 212, 255, 0.3);
        }

        .alert-error {
            background-color: rgba(255, 107, 107, 0.2);
            color: #ff6b6b;
            border: 1px solid rgba(255, 107, 107, 0.3);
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
                <a href="#" class="logo">Nahian <span style="color: #00d4ff;">Zarif</span></a>
                <ul class="nav-links">
                    <li><a href="#home">Home</a></li>
                    <li><a href="#about">About</a></li>
                    <li><a href="#skills">Skills</a></li>
                    <li><a href="#education">Education</a></li>
                    <li><a href="#work">Work</a></li>
                    <li><a href="#contact">Contact</a></li>
                </ul>
                <div>
                    <asp:Button ID="btnProposal" runat="server" Text="🎓 Hire Me" CssClass="btn-primary" OnClick="btnProposal_Click" />
                    <asp:Button ID="btnAdmin" runat="server" Text="👨‍💼 Admin" CssClass="btn-admin" OnClick="btnAdmin_Click" />
                </div>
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
                        <h4 style="margin-bottom: 1.5rem; color: #00d4ff;">Personal Information</h4>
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
                        <h4 style="margin-bottom: 1.5rem; color: #00d4ff;">Academic Overview</h4>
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
        <section id="skills" class="section animate-on-scroll">
            <div class="container">
                <h3 class="section-title">Technical Skills</h3>
                <p class="section-description">Here are my core technical competencies and expertise areas</p>
                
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

        <!-- Education Section -->
        <section id="education" class="section animate-on-scroll">
            <div class="container">
                <h3 class="section-title">Education</h3>
                <p class="section-description">My academic journey and educational achievements</p>
                
                <div class="education-timeline">
                    <asp:Repeater ID="rptEducation" runat="server">
                        <ItemTemplate>
                            <div class="education-item">
                                <div class="education-year"><%# Eval("Year") %></div>
                                <div class="education-content">
                                    <h4 class="education-degree"><%# Eval("Title") %></h4>
                                    <h5 class="education-school"><%# Eval("Institution") %></h5>
                                    <p class="education-desc"><%# Eval("Description") %></p>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </section>

        <!-- Work Experience Section -->
        <section id="work" class="section animate-on-scroll">
            <div class="container">
                <h3 class="section-title">Work Experience</h3>
                <p class="section-description">My professional journey and project experiences</p>
                
                <div class="work-grid">
                    <asp:Repeater ID="rptExperience" runat="server">
                        <ItemTemplate>
                            <div class="work-card">
                                <h4 class="work-title"><%# Eval("Title") %></h4>
                                <h5 class="work-company"><%# Eval("Duration") %></h5>
                                <p class="work-description"><%# Eval("Description") %></p>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
                
                <div style="text-align: center; margin-top: 3rem;">
                    <asp:Button ID="btnMarryMe" runat="server" Text="📄 View Complete Resume" CssClass="btn-primary" OnClick="btnMarryMe_Click" style="font-size: 1.2rem; padding: 15px 40px;" />
                </div>
            </div>
        </section>

        <!-- Admin Section -->
        <section id="admin" class="section animate-on-scroll" runat="server" visible="false">
            <div class="container">
                <h3 class="section-title">Admin Panel</h3>
                <p class="section-description">Administrative controls and management options</p>
                
                <div class="admin-panel">
                    <h4 class="admin-title">🛠️ Admin Controls</h4>
                    <div class="admin-buttons">
                        <asp:Button ID="btnManageSkills" runat="server" Text="Manage Skills" CssClass="admin-btn" OnClick="btnManageSkills_Click" />
                        <asp:Button ID="btnManageEducation" runat="server" Text="Manage Education" CssClass="admin-btn" OnClick="btnManageEducation_Click" />
                        <asp:Button ID="btnManageWork" runat="server" Text="Manage Work" CssClass="admin-btn" OnClick="btnManageWork_Click" />
                        <asp:Button ID="btnManageContact" runat="server" Text="Manage Contacts" CssClass="admin-btn" OnClick="btnManageContact_Click" />
                        <asp:Button ID="btnViewStats" runat="server" Text="View Statistics" CssClass="admin-btn" OnClick="btnViewStats_Click" />
                        <asp:Button ID="btnBackup" runat="server" Text="Backup Data" CssClass="admin-btn" OnClick="btnBackup_Click" />
                    </div>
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
                            <a href="#" title="GitHub"><i class="fab fa-github"></i></a>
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
                navbar.style.background = 'rgba(10, 10, 10, 0.95)';
                navbar.style.boxShadow = '0 2px 30px rgba(0,0,0,0.7)';
            } else {
                navbar.style.background = 'rgba(20, 20, 20, 0.95)';
                navbar.style.boxShadow = '0 2px 20px rgba(0,0,0,0.5)';
            }
        });

        // Enhanced interactive effects
        document.querySelectorAll('.skill-card, .work-card, .about-info').forEach(card => {
            card.addEventListener('mouseenter', function () {
                this.style.transform = 'translateY(-10px) scale(1.02)';
            });

            card.addEventListener('mouseleave', function () {
                this.style.transform = 'translateY(0) scale(1)';
            });
        });

        // Particle background effect
        function createParticle() {
            const particle = document.createElement('div');
            particle.style.position = 'fixed';
            particle.style.width = '4px';
            particle.style.height = '4px';
            particle.style.background = 'rgba(0, 212, 255, 0.5)';
            particle.style.borderRadius = '50%';
            particle.style.left = Math.random() * 100 + 'vw';
            particle.style.top = '100vh';
            particle.style.pointerEvents = 'none';
            particle.style.zIndex = '1';
            document.body.appendChild(particle);

            const animation = particle.animate([
                { transform: 'translateY(0px)', opacity: 1 },
                { transform: 'translateY(-100vh)', opacity: 0 }
            ], {
                duration: Math.random() * 3000 + 2000,
                easing: 'linear'
            });

            animation.onfinish = () => particle.remove();
        }

        // Create particles periodically
        setInterval(createParticle, 300);

        // Enhanced typing effect for hero title
        function typeWriter(element, text, speed = 100) {
            let i = 0;
            element.innerHTML = '';
            function typing() {
                if (i < text.length) {
                    element.innerHTML += text.charAt(i);
                    i++;
                    setTimeout(typing, speed);
                }
            }
            typing();
        }

        // Initialize typing effect when page loads
        setTimeout(() => {
            const titleElement = document.querySelector('.hero-content h1 span');
            if (titleElement) {
                const originalText = titleElement.textContent;
                typeWriter(titleElement, originalText, 150);
            }
        }, 1500);
    </script>
</body>
</html>

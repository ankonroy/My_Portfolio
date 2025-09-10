<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Portfolio.Default" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ankon Roy - Portfolio</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@300;400;600;700;800&family=Poppins:wght@100;200;300;400;500;600;700;800;900&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- CSS Files -->
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/responsive.css">
    <link rel="stylesheet" href="css/common.css">
</head>
<body>
    <form id="form1" runat="server">
        <!-- HEADER SECTION -->
        <header class="fixed-top">
            <div class="container d-flex justify-content-between">
                <div class="logo">
                    <h2>AR</h2>
                </div>
                <div class="navbar main-menu">
                    <ul class="d-flex gap-5">
                        <li class="toggler" onclick="toggleSideMenu()"><i class="fas fa-bars"></i></li>
                        <li class="items"><a class="text-white text-decoration-none" href="#home">Home</a></li>
                        <li class="items"><a class="text-white text-decoration-none" href="#about">About</a></li>
                        <li class="items"><a class="text-white text-decoration-none" href="#portfolio">Portfolio</a></li>
                        <li class="items"><a class="text-white text-decoration-none" href="#contact">Contact</a></li>
                        <li class="items"><a class="text-white text-decoration-none" href="#resume">Resume</a></li>
                    </ul>
                </div>
                <div id="myNav" class="overlay">
                    <div class="overlay-content d-grid justify-content-center text-center mt-5 gap-3">
                        <a class="text-white text-decoration-none" onclick="toggleSideMenu()" href="#home">Home</a>
                        <a class="text-white text-decoration-none" onclick="toggleSideMenu()" href="#about">About</a>
                        <a class="text-white text-decoration-none" onclick="toggleSideMenu()" href="#portfolio">Portfolio</a>
                        <a class="text-white text-decoration-none" onclick="toggleSideMenu()" href="#contact">Contact</a>
                        <a class="text-white text-decoration-none" onclick="toggleSideMenu()" href="#resume">Resume</a>
                    </div>
                </div>
            </div>
        </header>

        <!-- HOME SECTION -->
        <section id="home">
            <div class="container d-flex align-content-center justify-content-between">
                <div class="box1 text-white">
                    <h2 class="display-6">Hello,</h2>
                    <h1 class="display-2">I am Ankon Roy</h1>
                    <span class="display-5 fw-semibold role d-block">I am a <span id="element" class="text-danger"></span></span>
                    <div class="contact_links">
                        <ul class="d-flex gap-3 p-0 mt-5">
                            <li class="bg-white p-1 fs-3 icon d-flex justify-content-center align-items-center"><a href="https://www.facebook.com/ankon.roy.92754"><i class="fab fa-facebook-f"></i></a></li>
                            <li class="bg-white p-1 fs-3 icon d-flex justify-content-center align-items-center"><a href="https://www.linkedin.com/in/ankon-roy/"><i class="fab fa-linkedin-in"></i></a></li>
                            <li class="bg-white p-1 fs-3 icon d-flex justify-content-center align-items-center"><a href="https://github.com/ankonroy"><i class="fab fa-github"></i></a></li>
                        </ul>
                    </div>
                </div>
                <div class="box2">
                    <img src="img/my_photo.jpg" alt="My Image" runat="server" class="profile-img"/>
                </div>
            </div>
        </section>

        <!-- ABOUT SECTION -->
        <section id="about">
            <div class="container d-flex gap-4 p-5">
                <div class="skill">
                    <div class="image_label d-md-flex gap-4">
                        <div class="photo">
                            <img src="img/my_photo.jpg" alt="My Image" runat="server" class="about-img"/>
                        </div>
                        <div class="label">
                            <ul class="d-flex flex-column gap-3 p-0">
                                <li><span class="fw-semibold">Name:</span> Ankon Roy</li>
                                <li><span class="fw-semibold">Profile:</span> Full Stack Developer</li>
                                <li><span class="fw-semibold">Email:</span> ankonroy31416@gmail.com</li>
                                <li><span class="fw-semibold">Phone:</span> +8801991969096</li>
                            </ul>
                        </div>
                    </div>
                    <div class="skill-content mt-5">
                        <h2 class="text-center">My Skills</h2>
                        <div class="d-flex justify-content-around my-4">
                            <img class="stack-icon" src="img/html.png" alt="HTML" runat="server"/>
                            <img class="stack-icon" src="img/css.png" alt="CSS" runat="server"/>
                            <img class="stack-icon" src="img/js.png" alt="JS" runat="server"/>
                            <img class="stack-icon" src="img/bootstrap.png" alt="Bootstrap" runat="server"/>
                        </div>
                        <div class="d-flex justify-content-around my-4">
                            <img class="stack-icon" src="img/tailwind.png" alt="Tailwind" runat="server"/>
                            <img class="stack-icon" src="img/react.png" alt="React" runat="server"/>
                            <img class="stack-icon" src="img/sass.png" alt="SASS" runat="server"/>
                            <img class="stack-icon" src="img/github.png" alt="GitHub" runat="server"/>
                        </div>
                        <div class="d-flex justify-content-around my-4">
                            <img class="stack-icon" src="img/nodejs.png" alt="Node.js" runat="server"/>
                            <img class="stack-icon" src="img/express.png" alt="Express" runat="server"/>
                            <img class="stack-icon" src="img/mongodb.png" alt="MongoDB" runat="server"/>
                            <img class="stack-icon" src="img/net.png" alt=".NET" runat="server"/>
                        </div>
                    </div>
                </div>
                <div class="description">
                    <h2>About me</h2>
                    <div class="underline bg-primary"></div>
                    <p class="fs-6 mt-3 p-1">
                        Hi, I'm Ankon Roy — a passionate Computer Science and Engineering student at KUET with a love for creating impactful
                        digital experiences. My journey spans frontend development, backend development, and cybersecurity exploration, driven
                        by curiosity and a constant desire to improve.
                        <br><br>
                        I've built projects ranging from JavaFX desktop applications to Next.js and TypeScript web apps, NestJS backends, and
                        even Android apps. I'm comfortable working across the stack — from crafting clean, user-friendly interfaces to setting
                        up robust backend architectures with MongoDB and Node.js.
                        <br><br>
                        Alongside development, I also enjoy problem-solving through competitive
                        programming and building structured, maintainable software using modern practices.
                        <br><br>
                        Outside of coding, I invest time in self-growth and strategic thinking, drawing inspiration from books like Atomic Habits, and The Art of Thinking Clearly. I believe in building both technical and analytical
                        skills — because great solutions need both logic and creativity.
                    </p>
                </div>
            </div>
        </section>

        <!-- PORTFOLIO SECTION -->
        <!--
        <section id="portfolio">
            <div class="container text-center py-5">
                <h2 class="fw-semibold">PORTFOLIO</h2>
                <div class="underline bg-primary m-auto my-4"></div>
                <p>Checkout my projects</p>
                <div class="box d-flex justify-content-between mt-4">
                    <div class="proj bg-warning p-3 my-3 mx-auto">
                        <h3>Movie App</h3>
                        <p class="my-4">This is a React web application to show information about movies. It is designed and coded using HTML, SCSS, JavaScript, React, and Redux.</p>
                        <span><a href="https://rb.gy/48m8d" class="lnk">Click here</a> to view my project.</span>
                    </div>
                    <div class="proj bg-warning p-3 my-3 mx-auto">
                        <h3>Quiz App</h3>
                        <p class="my-4">This is a React web application where you can check your knowledge of JavaScript. Designed and coded using HTML, CSS, JavaScript, and React.</p>
                        <span><a href="https://rb.gy/zhp5v" class="lnk">Click here</a> to view my project.</span>
                    </div>
                    <div class="proj bg-warning p-3 my-3 mx-auto">
                        <h3>EVOGYM</h3>
                        <p class="my-4">This is a React web application for a gym. Designed and coded using HTML, Tailwind, Typescript, and React</p>
                        <span><a href="https://rb.gy/5cp2h" class="lnk">Click here</a> to view my project.</span>
                    </div>
                </div>
            </div>
        </section>
        -->

        <section id="portfolio">
            <div class="container text-center py-5">
                <h2 class="fw-semibold">PORTFOLIO</h2>
                <div class="underline bg-primary m-auto my-4"></div>
                <p>Checkout my projects</p>
        
                <div class="box d-flex justify-content-between mt-4 flex-wrap">
                    <asp:Repeater ID="rptProjects" runat="server">
                        <ItemTemplate>
                            <div class="proj bg-warning p-3 my-3 mx-auto">
                                <h3><%# Eval("Title") %></h3>
                                <p class="my-4"><%# Eval("Description") %></p>
                                <span><a href='<%# Eval("ProjectUrl") %>' class="lnk">Click here</a> to view my project.</span>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
        
                <!-- Admin link (you might want to hide this in production or show only to you) -->
                <div class="mt-4">
                    <a href="AdminLogin.aspx" class="btn btn-outline-secondary btn-sm">Admin Panel</a>
                </div>
            </div>
        </section>

        <!-- CONTACT SECTION -->
        <section id="contact">
            <div class="contact-section">
                <h2 class="fw-semibold">GET IN TOUCH</h2>
        
                <div class="contact-form">
                    <div class="form-group">
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Your Name" required="true"></asp:TextBox>
                    </div>
            
                    <div class="form-group">
                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" placeholder="Your Email" required="true"></asp:TextBox>
                    </div>
            
                    <div class="form-group">
                        <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="6" CssClass="form-control" placeholder="Your Message" required="true"></asp:TextBox>
                    </div>
            
                    <div class="form-group">
                        <asp:Button ID="btnSubmit" runat="server" Text="SEND MESSAGE" CssClass="btn btn-primary btn-block" OnClick="btnSubmit_Click" />
                    </div>
            
                    <div class="form-group">
                        <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
                    </div>
                </div>
            </div>
        </section>

        <!-- RESUME SECTION -->
        <footer id="resume">
            <div class="container text-center py-5">
                <h2 class="fw-semibold">RESUME</h2>
                <div class="underline bg-primary m-auto my-4"></div>
                <p>Download my resume</p>
                <asp:HyperLink ID="hlResume" runat="server" CssClass="btn btn-outline-primary" NavigateUrl="files/My Resume.pdf" Text="Download" Target="_blank"></asp:HyperLink>
            </div>
        </footer>
    </form>

    <!-- Typed.js Library -->
    <script src="https://unpkg.com/typed.js@2.0.16/dist/typed.umd.js"></script>
    <!-- Custom JavaScript -->
    <script src="js/main.js"></script>
</body>
</html>
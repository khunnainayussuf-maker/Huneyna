<!DOCTYPE html>
<html lang="sw">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Khunnaina Modern Fashion - Mtindo wa Kielektroniki Zanzibar</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --coral: #FF7F50;
            --coral-light: #FFA07A;
            --ivory: #FFFFF0;
            --white: #FFFFFF;
            --dark: #2C3E50;
            --gray: #7F8C8D;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.6;
            color: var(--dark);
            background: linear-gradient(135deg, var(--ivory) 0%, var(--white) 100%);
        }

        /* Header & Navigation */
        header {
            background: var(--white);
            box-shadow: 0 2px 15px rgba(0,0,0,0.1);
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
        }

        .header-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            display: flex;
            align-items: center;
            font-size: 1.5rem;
            font-weight: bold;
            color: var(--coral);
        }

        .logo i {
            font-size: 2rem;
            margin-right: 0.5rem;
        }

        nav ul {
            display: flex;
            list-style: none;
            gap: 2rem;
        }

        nav a {
            text-decoration: none;
            color: var(--dark);
            font-weight: 500;
            transition: color 0.3s;
            position: relative;
        }

        nav a:hover {
            color: var(--coral);
        }

        nav a::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 0;
            height: 2px;
            background: var(--coral);
            transition: width 0.3s;
        }

        nav a:hover::after {
            width: 100%;
        }

        /* Mobile Menu */
        .menu-toggle {
            display: none;
            background: none;
            border: none;
            font-size: 1.5rem;
            color: var(--coral);
            cursor: pointer;
        }

        /* Hero Section */
        .hero {
            margin-top: 80px;
            background: linear-gradient(135deg, var(--coral) 0%, var(--coral-light) 100%);
            color: var(--white);
            padding: 4rem 2rem;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .hero::before {
            content: '👕';
            position: absolute;
            font-size: 15rem;
            opacity: 0.1;
            top: -50px;
            right: -50px;
            transform: rotate(-15deg);
        }

        .hero h1 {
            font-size: 3rem;
            margin-bottom: 1rem;
            animation: fadeInUp 1s ease;
        }

        .hero p {
            font-size: 1.2rem;
            margin-bottom: 2rem;
            animation: fadeInUp 1s ease 0.2s;
            animation-fill-mode: both;
        }

        .cta-button {
            display: inline-block;
            background: var(--white);
            color: var(--coral);
            padding: 1rem 2rem;
            text-decoration: none;
            border-radius: 50px;
            font-weight: bold;
            transition: transform 0.3s, box-shadow 0.3s;
            animation: fadeInUp 1s ease 0.4s;
            animation-fill-mode: both;
        }

        .cta-button:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        /* Sections */
        section {
            padding: 4rem 2rem;
            max-width: 1200px;
            margin: 0 auto;
        }

        .section-title {
            text-align: center;
            font-size: 2.5rem;
            color: var(--coral);
            margin-bottom: 3rem;
            position: relative;
        }

        .section-title::after {
            content: '';
            display: block;
            width: 80px;
            height: 4px;
            background: var(--coral);
            margin: 0.5rem auto;
            border-radius: 2px;
        }

        /* About Section */
        .about {
            background: var(--white);
            border-radius: 20px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            padding: 3rem;
            margin-bottom: 3rem;
        }

        .about-content {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 3rem;
            align-items: center;
        }

        .about-text {
            color: var(--gray);
            line-height: 1.8;
        }

        .about-image {
            background: linear-gradient(135deg, var(--coral) 0%, var(--coral-light) 100%);
            height: 300px;
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 5rem;
            color: var(--white);
        }

        /* Fashion Categories */
        .fashion-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
            margin-bottom: 3rem;
        }

        .fashion-card {
            background: var(--white);
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .fashion-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }

        .card-header {
            background: linear-gradient(135deg, var(--coral) 0%, var(--coral-light) 100%);
            color: var(--white);
            padding: 2rem;
            text-align: center;
            font-size: 1.5rem;
            font-weight: bold;
        }

        .card-content {
            padding: 2rem;
            color: var(--gray);
        }

        .card-content ul {
            list-style: none;
            padding-left: 1rem;
        }

        .card-content li {
            margin-bottom: 0.8rem;
            position: relative;
            padding-left: 1.5rem;
        }

        .card-content li::before {
            content: '✨';
            position: absolute;
            left: 0;
        }

        /* Contact Section */
        .contact {
            background: linear-gradient(135deg, var(--coral) 0%, var(--coral-light) 100%);
            color: var(--white);
            border-radius: 20px;
            padding: 3rem;
            margin-bottom: 3rem;
        }

        .contact-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            text-align: center;
        }

        .contact-item {
            background: rgba(255,255,255,0.2);
            padding: 1.5rem;
            border-radius: 10px;
            backdrop-filter: blur(10px);
        }

        .contact-item i {
            font-size: 2.5rem;
            margin-bottom: 1rem;
        }

        .contact-item h3 {
            margin-bottom: 0.5rem;
        }

        .contact-item a {
            color: var(--white);
            text-decoration: none;
            font-weight: bold;
        }

        .contact-item a:hover {
            text-decoration: underline;
        }

        /* Social Media Section */
        .social-section {
            background: var(--white);
            border-radius: 20px;
            padding: 3rem;
            text-align: center;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }

        .social-icons {
            display: flex;
            justify-content: center;
            gap: 2rem;
            margin-top: 2rem;
        }

        .social-icon {
            display: inline-block;
            width: 60px;
            height: 60px;
            line-height: 60px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--coral) 0%, var(--coral-light) 100%);
            color: var(--white);
            font-size: 1.5rem;
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .social-icon:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(255,127,80,0.4);
        }

        /* Employee Registration Form */
        .registration-form {
            background: var(--white);
            border-radius: 20px;
            padding: 3rem;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            margin-bottom: 3rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: bold;
            color: var(--coral);
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 1rem;
            border: 2px solid var(--ivory);
            border-radius: 10px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: var(--coral);
        }

        .submit-btn {
            background: linear-gradient(135deg, var(--coral) 0%, var(--coral-light) 100%);
            color: var(--white);
            padding: 1rem 2rem;
            border: none;
            border-radius: 50px;
            font-size: 1.1rem;
            font-weight: bold;
            cursor: pointer;
            width: 100%;
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255,127,80,0.4);
        }

        /* Footer */
        footer {
            background: var(--dark);
            color: var(--white);
            text-align: center;
            padding: 2rem;
        }

        footer p {
            margin-bottom: 0.5rem;
        }

        /* Animations */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .menu-toggle {
                display: block;
            }

            nav {
                position: absolute;
                top: 100%;
                left: 0;
                width: 100%;
                background: var(--white);
                max-height: 0;
                overflow: hidden;
                transition: max-height 0.3s;
                box-shadow: 0 5px 10px rgba(0,0,0,0.1);
            }

            nav.active {
                max-height: 300px;
            }

            nav ul {
                flex-direction: column;
                padding: 1rem;
                gap: 1rem;
            }

            .hero h1 {
                font-size: 2rem;
            }

            .about-content {
                grid-template-columns: 1fr;
            }

            .section-title {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <!-- Header & Navigation -->
    <header>
        <div class="header-container">
            <div class="logo">
                <i class="fas fa-tshirt"></i>
                Khunnaina Modern Fashion
            </div>
            <button class="menu-toggle" onclick="toggleMenu()">
                <i class="fas fa-bars"></i>
            </button>
            <nav id="navbar">
                <ul>
                    <li><a href="#home">Nyumbani</a></li>
                    <li><a href="#about">Kuhusu Sisi</a></li>
                    <li><a href="#boys">Mitindo ya Kiume</a></li>
                    <li><a href="#girls">Mitindo ya Kike</a></li>
                    <li><a href="#contact">Mawasiliano</a></li>
                    <li><a href="#register">Usajili Wafanyakazi</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="hero" id="home">
        <h1>Karibu Khunnaina Modern Fashion</h1>
        <p>Toka Zanzibar kwa ajili ya mitindo ya hali ya juu kwa wavulana na wasichana wa kizazi kipya</p>
        <a href="#about" class="cta-button">Jifunze Zaidi</a>
    </section>

    <!-- About Section -->
    <section id="about">
        <h2 class="section-title">Kuhusu Sisi</h2>
        <div class="about">
            <div class="about-content">
                <div class="about-text">
                    <h3>Mtindo wa Kielektroniki kwa Kila Mtu</h3>
                    <p>
                        Khunnaina Modern Fashion ni kampuni inayotokea Zanzibar inayohudumia jamii kwa mitindo ya hali ya juu 
                        ya mavazi kwa ajili ya wavulana na wasichana. Tunalenga kuleta mabadiliko katika kiwango cha mitindo 
                        katika jamii yetu kupitia ubunifu na ubora.
                    </p>
                    <p>
                        Chini ya uongozi wa Khunnaina Mussa, tunahakikisha kila mtindo unaendana na mahitaji ya kizazi kipya 
                        bila kusahau utamaduni wetu wa Kiswahili. Tumekuwa tukiwawezesha vijana na wasichana kujitambua 
                        kupitia mavazi yenye kuvutia na ya kisasa.
                    </p>
                </div>
                <div class="about-image">
                    <i class="fas fa-tshirt"></i>
                </div>
            </div>
        </div>
    </section>

    <!-- Boys Fashion Section -->
    <section id="boys">
        <h2 class="section-title">Mitindo ya Kiume</h2>
        <div class="fashion-grid">
            <div class="fashion-card">
                <div class="card-header">
                    <i class="fas fa-user-tie"></i> Mavazi ya Ofisini
                </div>
                <div class="card-content">
                    <p>Mitindo ya kisasa ya kiume kazini:</p>
                    <ul>
                        <li>Suruali za mtindo</li>
                        <li>Shati za kisasa</li>
                        <li>Koti za hali ya juu</li>
                        <li>Viatu vya kibinafsi</li>
                    </ul>
                </div>
            </div>
            <div class="fashion-card">
                <div class="card-header">
                    <i class="fas fa-tshirt"></i> Mavazi ya Jioni
                </div>
                <div class="card-content">
                    <p>Raha na starehe na mitindo yetu:</p>
                    <li>Jeans za kisasa</li>
                    <li>T-shirts za ubunifu</li>
                    <li>Hoodies za kuvutia</li>
                    <li>Viarusi vya mitindo</li>
                </div>
            </div>
            <div class="fashion-card">
                <div class="card-header">
                    <i class="fas fa-star"></i> Mitindo ya Kipekee
                </div>
                <div class="card-content">
                    <p>Onyesha utajiri wako:</p>
                    <li>Mavazi ya sherehe</li>
                    <li>Vito vya thamani</li>
                    <li>Mitindo ya kipekee</li>
                    <li>Usafirishaji wa kimataifa</li>
                </div>
            </div>
        </div>
    </section>

    <!-- Girls Fashion Section -->
    <section id="girls">
        <h2 class="section-title">Mitindo ya Kike</h2>
        <div class="fashion-grid">
            <div class="fashion-card">
                <div class="card-header">
                    <i class="fas fa-female"></i> Mavazi ya Ofisini
                </div>
                <div class="card-content">
                    <p>Ubunifu wa kike kazini:</p>
                    <ul>
                        <li>Midi dresses za kisasa</li>
                        <li>Blazers za kike</li>
                        <li>Skirt suits za hali ya juu</li>
                        <li>Viatu vya mwanamke</li>
                    </ul>
                </div>
            </div>
            <div class="fashion-card">
                <div class="card-header">
                    <i class="fas fa-heart"></i> Mavazi ya Jioni
                </div>
                <div class="card-content">
                    <p>Raha na kujitolea:</p>
                    <li>Leggings za kuvutia</li>
                    <li>Tops za mitindo</li>
                        <li>Jumpers za starehe</li>
                        <li>Sneakers za kike</li>
                    </ul>
                </div>
            </div>
            <div class="fashion-card">
                <div class="card-header">
                    <i class="fas fa-gem"></i> Mitindo ya Kipekee
                </div>
                <div class="card-content">
                    <p>Urembo na utajiri:</p>
                    <li>Gowns za sherehe</li>
                    <li>Vito vya dhahabu</li>
                    <li> Designer handbags</li>
                    <li>Viarusi vya kipekee</li>
                </div>
            </div>
        </div>
    </section>

    <!-- Contact Section -->
    <section id="contact">
        <h2 class="section-title">Wasiliana Nasi</h2>
        <div class="contact">
            <div class="contact-grid">
                <div class="contact-item">
                    <i class="fab fa-whatsapp"></i>
                    <h3>WhatsApp</h3>
                    <p>Piga au ujumuishe</p>
                    <a href="https://wa.me/255755765946" target="_blank">0755 765 946</a>
                </div>
                <div class="contact-item">
                    <i class="fas fa-envelope"></i>
                    <h3>Barua Pepe</h3>
                    <p>Tuma ujumbe wowote</p>
                    <a href="mailto:khunnainayussuf@gmail.com">khunnainayussuf@gmail.com</a>
                </div>
                <div class="contact-item">
                    <i class="fas fa-map-marker-alt"></i>
                    <h3>Eneo</h3>
                    <p>Zanzibar, Tanzania</p>
                    <p>Karibu kutembelea duka letu</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Social Media Section -->
    <section>
        <h2 class="section-title">Tembelea Mitandao Yetu ya Kijamii</h2>
        <div class="social-section">
            <p>Fuatilia mitindo yetu ya hivi punde kupitia mitandao yetu ya kijamii</p>
            <div class="social-icons">
                <a href="https://www.instagram.com/Nnaynah_08" target="_blank" class="social-icon">
                    <i class="fab fa-instagram"></i>
                </a>
                <a href="https://www.tiktok.com/@Nnayna" target="_blank" class="social-icon">
                    <i class="fab fa-tiktok"></i>
                </a>
                <a href="https://www.youtube.com" target="_blank" class="social-icon">
                    <i class="fab fa-youtube"></i>
                </a>
                <a href="https://wa.me/255755765946" target="_blank" class="social-icon">
                    <i class="fab fa-whatsapp"></i>
                </a>
            </div>
            <p style="margin-top: 1rem;">
                <strong>Instagram:</strong> @Nnaynah_08 | 
                <strong>TikTok:</strong> @Nnayna | 
                <strong>YouTube:</strong> Khunnaina Modern Fashion
            </p>
        </div>
    </section>

    <!-- Employee Registration Form -->
    <section id="register">
        <h2 class="section-title">Usajili Wafanyakazi</h2>
        <div class="registration-form">
            <p style="text-align: center; margin-bottom: 2rem; color: var(--gray);">
                Je, ungependa kuwa sehemu ya timu yetu? Jaza fomu hapa chini!
            </p>
            <form id="employeeForm">
                <div class="form-group">
                    <label for="fullName">Jina Kamili *</label>
                    <input type="text" id="fullName" name="fullName" required>
                </div>
                <div class="form-group">
                    <label for="email">Barua Pepe *</label>
                    <input type="email" id="email" name="email" required>
                </div>
                <div class="form-group">
                    <label for="phone">Namba ya Simu *</label>
                    <input type="tel" id="phone" name="phone" required>
                </div>
                <div class="form-group">
                    <label for="position">Nafasi Unayoitaka *</label>
                    <select id="position" name="position" required>
                        <option value="">Chagua...</option>
                        <option value="designer">Mbunifu wa Mitindo</option>
                        <option value="sales">Mfanyakazi wa Mauzo</option>
                        <option value="marketing">Mtaalam wa Masoko</option>
                        <option value="tailor">Mshonaji</option>
                        <option value="model">Mfanyi Kazi wa Mitindo</option>
                        <option value="other">Nyinginezo</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="experience">Uzoefu (Miaka)</label>
                    <input type="number" id="experience" name="experience" min="0" max="50">
                </div>
                <div class="form-group">
                    <label for="message">Ujumbe Zaidi</label>
                    <textarea id="message" name="message" rows="4" placeholder="Elezea kuh uzuri wako..."></textarea>
                </div>
                <button type="submit" class="submit-btn">
                    <i class="fas fa-paper-plane"></i> Tuma Ombi
                </button>
            </form>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <p>&copy; 2024 Khunnaina Modern Fashion. Haki zote zimehifadhiwa.</p>
        <p>Imetengenezwa na Khunnaina Mussa | Zanzibar, Tanzania</p>
        <p style="margin-top: 1rem;">
            <i class="fas fa-heart" style="color: var(--coral);"></i> 
            Tupo kwa ajili yako, mtindo wako, heshima yako!
        </p>
    </footer>

    <script>
        // Toggle mobile menu
        function toggleMenu() {
            const navbar = document.getElementById('navbar');
            navbar.classList.toggle('active');
        }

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
                    // Close mobile menu if open
                    document.getElementById('navbar').classList.remove('active');
                }
            });
        });

        // Form submission
        document.getElementById('employeeForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            // Get form data
            const formData = new FormData(this);
            const data = Object.fromEntries(formData);
            
            // Here you would normally send the data to a server
            alert(`Asante ${data.fullName}! Ombi lako limepokelewa. Tutawasiliana nawe kupitia ${data.email} au ${data.phone} karibuni.`);
            
            // Reset form
            this.reset();
        });

        // Add scroll effect to header
        window.addEventListener('scroll', function() {
            const header = document.querySelector('header');
            if (window.scrollY > 100) {
                header.style.boxShadow = '0 5px 20px rgba(0,0,0,0.1)';
            } else {
                header.style.boxShadow = '0 2px 15px rgba(0,0,0,0.1)';
            }
        });
    </script>
</body>
</html>

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="DDFootWear.Models.Common.Home" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DDFootWear - Premium Footwear Collection</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/aos/2.3.4/aos.css" rel="stylesheet" />

    <!-- Your existing CSS (truncated here for brevity in this snippet) -->
    <style>
        /* include all the CSS from earlier as-is */
        /* ... */
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navigation -->
        <nav class="navbar navbar-expand-lg" id="mainNav">
            <div class="container">
                <a class="navbar-brand" href="#">DD<span style="color:#3498db;">FootWear</span></a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navContent">
                    <span class="navbar-toggler-icon"><i class="fa fa-bars"></i></span>
                </button>
                <div class="collapse navbar-collapse" id="navContent">
                    <ul class="navbar-nav ms-auto mb-2 mb-lg-0 align-items-center">
                        <li class="nav-item"><a class="nav-link" href="#features">Features</a></li>
                        <li class="nav-item"><a class="nav-link" href="#products">Products</a></li>
                        <li class="nav-item"><a class="nav-link" href="#cta">Join</a></li>
                        <li class="nav-item"><a class="nav-link" href="#contact">Contact</a></li>
                        <li class="nav-item">
                            <a href="Login.aspx" class="btn-login">Login</a>
                        </li>
                        <li class="nav-item">
                            <a href="Register.aspx" class="btn-register">Register</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Hero -->
        <section class="hero-section">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-lg-7" data-aos="fade-right">
                        <div class="hero-content">
                            <h1 class="hero-title">Step into Comfort & Style</h1>
                            <p class="hero-subtitle">Premium Footwear for Every Journey</p>
                            <p class="hero-description">
                                Discover the latest in footwear innovation. From casual to formal, our collection is crafted to elevate your every step.
                            </p>
                            <a href="#products" class="btn-hero primary">Shop Now</a>
                            <a href="Contact.aspx" class="btn-hero">Get In Touch</a>
                        </div>
                    </div>
                    <div class="col-lg-5 text-center" data-aos="fade-left">
                        <div class="hero-shoe-showcase">
                            <div class="hero-shoe-main"><i class="fa-solid fa-shoe-prints"></i></div>
                            <div class="floating-shoes">
                                <div class="floating-shoe"><i class="fa-solid fa-sneaker"></i></div>
                                <div class="floating-shoe"><i class="fa-solid fa-boot"></i></div>
                                <div class="floating-shoe"><i class="fa-solid fa-shoe-prints"></i></div>
                                <div class="floating-shoe"><i class="fa-solid fa-shoe-prints"></i></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Features -->
        <section class="features-section" id="features">
            <div class="container">
                <div class="row g-4 mb-5" data-aos="fade-up">
                    <div class="col-md-4">
                        <div class="feature-card">
                            <div class="feature-icon"><i class="fa-solid fa-shipping-fast"></i></div>
                            <h3 class="feature-title">Fast Delivery</h3>
                            <p class="feature-description">Get your shoes delivered to your doorstep with express shipping options.</p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="feature-card">
                            <div class="feature-icon"><i class="fa-solid fa-star"></i></div>
                            <h3 class="feature-title">Premium Quality</h3>
                            <p class="feature-description">Handpicked materials and expert craftsmanship for lasting comfort.</p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="feature-card">
                            <div class="feature-icon"><i class="fa-solid fa-users"></i></div>
                            <h3 class="feature-title">Trusted by Thousands</h3>
                            <p class="feature-description">Our customers love us — check out real reviews and ratings.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Products -->
        <section class="products-section" id="products">
            <div class="container">
                <div class="text-center mb-5" data-aos="fade-up">
                    <h2 class="mb-3">Featured Products</h2>
                    <p>Explore our curated selection of bestsellers and new arrivals.</p>
                </div>

                <asp:Repeater ID="RptProducts" runat="server" OnItemDataBound="RptProducts_ItemDataBound">
                    <HeaderTemplate>
                        <div class="row">
                    </HeaderTemplate>
                    <ItemTemplate>
                        <div class="col-md-6 col-lg-4 mb-4" data-aos="zoom-in">
                            <div class="product-card">
                                <div class='product-image < Eval("CategoryCss") >'>
                                    <div class="product-badge">< Eval("Badge") ></div>
                                </div>
                                <div class="product-info">
                                    <div class="product-title">< Eval("Title") ></div>
                                    <div class="d-flex align-items-baseline">
                                        <div class="product-price">Rs. < Eval("Price") ></div>
                                        <div class="product-old-price">
                                            < Eval("OldPrice") != DBNull.Value ? "Rs. " + Eval("OldPrice") : String.Empty >
                                        </div>
                                    </div>
                                    <div class="product-description">< Eval("ShortDescription") ></div>
                                    <div class="product-rating">
                                        <div class="stars" runat="server" id="starsContainer">
                                            <!-- populated in code-behind -->
                                        </div>
                                        <div class="rating-text">(< Eval("Reviews") > reviews)</div>
                                    </div>
                                    <asp:Button runat="server" Text="Add to Cart" CssClass="btn-product" CommandName="AddToCart" CommandArgument='< Eval("Id") >' />
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                    <FooterTemplate>
                        </div>
                    </FooterTemplate>
                </asp:Repeater>
            </div>
        </section>

        <!-- CTA -->
        <section class="cta-section" id="cta">
            <div class="container">
                <h2 class="cta-title" data-aos="fade-up">Ready to Elevate Your Steps?</h2>
                <p class="cta-description" data-aos="fade-up" data-aos-delay="100">
                    Join thousands who trust DD FootWear. Sign up now and get exclusive early access to new collections and offers.
                </p>
                <a href="Register.aspx" class="btn-cta" data-aos="zoom-in">Get Started</a>
            </div>
        </section>

        <!-- Newsletter -->
        <section class="newsletter-section" id="contact">
            <div class="container">
                <div class="text-center mb-4" data-aos="fade-up">
                    <h3>Subscribe to Our Newsletter</h3>
                    <p>Be the first to know about new arrivals and special offers.</p>
                </div>
                <div class="newsletter-form" data-aos="fade-up" data-aos-delay="100">
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control form-control-lg mb-3" Placeholder="Your email address" />
                    <asp:Button ID="btnSubscribe" runat="server" Text="Subscribe" CssClass="btn-cta" OnClick="BtnSubscribe_Click" />
                    <asp:Label ID="lblSubscribeMsg" runat="server" CssClass="form-text mt-2" />
                </div>
            </div>
        </section>

        <!-- Footer -->
        <footer class="footer">
            <div class="container">
                <div class="row">
                    <div class="col-md-4 footer-section" data-aos="fade-up">
                        <h4 class="footer-title">About DD FootWear</h4>
                        <p>Leading the way in premium footwear with unmatched quality and service across Sri Lanka.</p>
                    </div>
                    <div class="col-md-2 footer-section" data-aos="fade-up" data-aos-delay="100">
                        <h4 class="footer-title">Links</h4>
                        <ul class="footer-links">
                            <li><a href="#">Home</a></li>
                            <li><a href="#features">Features</a></li>
                            <li><a href="#products">Products</a></li>
                            <li><a href="Contact.aspx">Contact</a></li>
                        </ul>
                    </div>
                    <div class="col-md-3 footer-section" data-aos="fade-up" data-aos-delay="200">
                        <h4 class="footer-title">Support</h4>
                        <ul class="footer-links">
                            <li><a href="FAQ.aspx">FAQ</a></li>
                            <li><a href="Terms.aspx">Terms</a></li>
                            <li><a href="Privacy.aspx">Privacy</a></li>
                        </ul>
                    </div>
                    <div class="col-md-3 footer-section" data-aos="fade-up" data-aos-delay="300">
                        <h4 class="footer-title">Follow Us</h4>
                        <div class="social-icons">
                            <a href="https://www.facebook.com/ICBTsrilanka/" class="social-icon"><i class="fa-brands fa-facebook"></i></a>
                            <a href="https://www.instagram.com/icbtsrilanka/" class="social-icon"><i class="fa-brands fa-instagram"></i></a>
                            <a href="https://x.com/icbt_campus?lang=bn" class="social-icon"><i class="fa-brands fa-twitter"></i></a>
                            <a href="https://www.youtube.com/channel/UC3bDumjXNsq2ixYkUT7wT_g" class="social-icon"><i class="fa-brands fa-youtube"></i></a>
                        </div>
                    </div>
                </div>
                <div class="footer-bottom mt-4">
                    <p>&copy; <%: DateTime.Now.Year %> DD FootWear. All rights reserved.</p>
                </div>
            </div>
        </footer>

        <!-- Scripts -->
        <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/aos/2.3.4/aos.js"></script>
        <script>
            AOS.init({
                duration: 800,
                once: true
            });

            window.addEventListener('scroll', function () {
                const nav = document.getElementById('mainNav');
                if (window.scrollY > 50) {
                    nav.classList.add('scrolled');
                } else {
                    nav.classList.remove('scrolled');
                }
            });
        </script>
    </form>
</body>
</html>

<%-- 
    Document   : index
    Created on : 25-Feb-2026, 9:55:28 am
    Author     : Smiley Raj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Sanju | Wedding Hall Booking</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"/>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
  <link rel="preconnect" href="https://fonts.googleapis.com"/>
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;0,600;1,300;1,400&family=Jost:wght@300;400;500&display=swap" rel="stylesheet"/>
  <link rel="stylesheet" href="css/Style.css"/>
</head>
<body>

  <!-- NAV -->
  <nav class="navbar navbar-expand-lg fixed-top" id="mainNav">
    <div class="container">
      <a class="navbar-brand" href="#">
        <span class="brand-icon">✦</span> Sanju Hall
      </a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
        <span class="toggler-icon"><span></span><span></span><span></span></span>
      </button>
      <div class="collapse navbar-collapse" id="navMenu">
        <ul class="navbar-nav ms-auto align-items-center gap-3">
          <li class="nav-item"><a class="nav-link nav-cta" href="admin-login.jsp">Admin</a></li>
          <li class="nav-item"><a class="nav-link nav-cta" href="owner-login.jsp">Owner</a></li>
          <li class="nav-item"><a class="nav-link nav-cta" href="user-login.jsp">User</a></li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- HERO -->
  <section class="hero-section" id="hero">
    <div class="hero-bg">
      <div class="hero-overlay"></div>
      <div class="petals-container" id="petals"></div>
    </div>
    <div class="container hero-content">
      <div class="row align-items-center min-vh-100">
        <div class="col-lg-7">
          <p class="hero-eyebrow reveal-up">Since 2026 · Cuddalore, Tamil Nadu</p>
          <h1 class="hero-title reveal-up delay-1">
            JayaBharathi<br/><em>magal</em>
          </h1></div>
<!--          <p class="hero-subtitle reveal-up delay-2">
            Breathtaking venues crafted for the most sacred day of your life. Bespoke elegance, flawless service, timeless memories.
          </p>-->
<!--          <div class="hero-actions reveal-up delay-3">
            <a href="#booking" class="btn-primary-custom">Reserve Your Date</a>
            <a href="#halls" class="btn-ghost-custom ms-3">Explore Halls</a>
          </div>-->
<!--          <div class="hero-stats reveal-up delay-4">-->
<!--            <div class="stat-item">
              <span class="stat-num" data-target="1200">0</span><span>+</span>
              <span class="stat-label">Weddings Hosted</span>
            </div>-->
<!--            <div class="stat-divider"></div>-->
<!--            <div class="stat-item">
              <span class="stat-num" data-target="6">0</span>
              <span class="stat-label">Unique Venues</span>
            </div>-->
<!--            <div class="stat-divider"></div>-->
<!--            <div class="stat-item">
              <span class="stat-num" data-target="25">0</span><span>+</span>
              <span class="stat-label">Years of Excellence</span>
            </div>-->
<!--          </div>-->
        
        <div class="col-lg-5 d-none d-lg-block">
          <div class="hero-card reveal-right delay-2">
            <div class="hero-card-img">
              <img src="https://images.unsplash.com/photo-1519225421980-715cb0215aed?w=600&q=80" alt="Wedding Hall"/>
            </div>
            <div class="hero-card-badge">
              <i class="fas fa-star"></i> 4.9 · Rated #1 in Cuddalore
            </div>
          </div>
        </div>
      </div>
    </div>
<!--    <div class="scroll-indicator">
      <span>Scroll</span>
      <div class="scroll-line"></div>
    </div>-->
  </section>

<!--   MARQUEE RIBBON 
  <div class="ribbon-wrap">
    <div class="ribbon-track">
      <span>© 2025</span><span class="dot">✦</span>
      <span>JB Wedding Hall</span><span class="dot">✦</span>
      <span>All rights reserved</span><span class="dot">✦</span>
      <span>Cuddalore</span><span class="dot">✦</span>-->
<!--      <span>Royal Palace Hall</span><span class="dot">✦</span>
      <span>Lakeside Gazebo</span><span class="dot">✦</span>
      <span>Grand Ballroom</span><span class="dot">✦</span>
      <span>Garden Pavilion</span><span class="dot">✦</span>
      <span>Rooftop Terrace</span><span class="dot">✦</span>
      <span>Royal Palace Hall</span><span class="dot">✦</span>
      <span>Crystal Chapel</span><span class="dot">✦</span>
      <span>Lakeside Gazebo</span><span class="dot">✦</span>-->
<!--    </div>
  </div>-->

<!--   HALLS 
  <section class="halls-section section-pad" id="halls">
    <div class="container">
      <div class="section-header text-center">
        <p class="section-eyebrow reveal-up">Our Venues</p>
        <h2 class="section-title reveal-up delay-1">Choose Your <em>Perfect Setting</em></h2>
        <p class="section-desc reveal-up delay-2">Six extraordinary spaces, each with its own soul and splendor</p>
      </div>
      <div class="row g-4 mt-4">
         Hall Card 1 
        <div class="col-lg-4 col-md-6">
          <div class="hall-card reveal-up delay-1">
            <div class="hall-img-wrap">
              <img src="https://images.unsplash.com/photo-1511795409834-ef04bbd61622?w=600&q=80" alt="Grand Ballroom"/>
              <div class="hall-tag">Most Popular</div>
              <div class="hall-hover-overlay">
                <a href="#booking" class="btn-outline-light-custom">Book This Hall</a>
              </div>
            </div>
            <div class="hall-info">
              <div class="hall-meta">
                <span><i class="fas fa-users"></i> Up to 800 guests</span>
                <span class="hall-price">From ₹1,20,000</span>
              </div>
              <h3 class="hall-name">Grand Ballroom</h3>
              <p class="hall-desc">Opulent chandeliers, marble flooring, and soaring 30-ft ceilings define this crown jewel of our collection.</p>
              <div class="hall-features">
                <span><i class="fas fa-check"></i> AC</span>
                <span><i class="fas fa-check"></i> Stage</span>
                <span><i class="fas fa-check"></i> Catering</span>
                <span><i class="fas fa-check"></i> Parking</span>
              </div>
            </div>
          </div>
        </div>
         Hall Card 2 
        <div class="col-lg-4 col-md-6">
          <div class="hall-card reveal-up delay-2">
            <div class="hall-img-wrap">
              <img src="https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?w=600&q=80" alt="Garden Pavilion"/>
              <div class="hall-hover-overlay">
                <a href="#booking" class="btn-outline-light-custom">Book This Hall</a>
              </div>
            </div>
            <div class="hall-info">
              <div class="hall-meta">
                <span><i class="fas fa-users"></i> Up to 400 guests</span>
                <span class="hall-price">From ₹75,000</span>
              </div>
              <h3 class="hall-name">Garden Pavilion</h3>
              <p class="hall-desc">Lush greenery and open skies create an enchanting outdoor experience for intimate garden weddings.</p>
              <div class="hall-features">
                <span><i class="fas fa-check"></i> Open Air</span>
                <span><i class="fas fa-check"></i> Floral Décor</span>
                <span><i class="fas fa-check"></i> Catering</span>
                <span><i class="fas fa-check"></i> Valet</span>
              </div>
            </div>
          </div>
        </div>
         Hall Card 3 
        <div class="col-lg-4 col-md-6">
          <div class="hall-card reveal-up delay-3">
            <div class="hall-img-wrap">
              <img src="https://images.unsplash.com/photo-1478146522219-d4d2f72d1890?w=600&q=80" alt="Royal Palace Hall"/>
              <div class="hall-tag hall-tag-luxury">Luxury</div>
              <div class="hall-hover-overlay">
                <a href="#booking" class="btn-outline-light-custom">Book This Hall</a>
              </div>
            </div>
            <div class="hall-info">
              <div class="hall-meta">
                <span><i class="fas fa-users"></i> Up to 1000 guests</span>
                <span class="hall-price">From ₹2,00,000</span>
              </div>
              <h3 class="hall-name">Royal Palace Hall</h3>
              <p class="hall-desc">Majestic columns, gold-leaf accents, and a regal ambiance fit for royalty — your grandest day deserves this.</p>
              <div class="hall-features">
                <span><i class="fas fa-check"></i> AC</span>
                <span><i class="fas fa-check"></i> Bridal Suite</span>
                <span><i class="fas fa-check"></i> Valet</span>
                <span><i class="fas fa-check"></i> AV Setup</span>
              </div>
            </div>
          </div>
        </div>
      </div>
      <div class="text-center mt-5 reveal-up">
        <a href="#booking" class="btn-secondary-custom">View All 6 Halls</a>
      </div>
    </div>
  </section>

   SERVICES 
  <section class="services-section section-pad" id="services">
    <div class="container">
      <div class="row align-items-center">
        <div class="col-lg-5 reveal-left">
          <p class="section-eyebrow">What We Offer</p>
          <h2 class="section-title">Everything Your <em>Dream Day</em> Needs</h2>
          <p class="section-desc">From the first petal to the last dance — we orchestrate every detail so you can simply live the moment.</p>
          <a href="#booking" class="btn-primary-custom mt-3">Start Planning</a>
        </div>
        <div class="col-lg-7 reveal-right">
          <div class="row g-3 mt-4 mt-lg-0">
            <div class="col-6">
              <div class="service-card">
                <div class="service-icon"><i class="fas fa-utensils"></i></div>
                <h4>Gourmet Catering</h4>
                <p>Authentic Tamil, North Indian, Continental, and fusion menus crafted by award-winning chefs.</p>
              </div>
            </div>
            <div class="col-6">
              <div class="service-card service-card-dark">
                <div class="service-icon"><i class="fas fa-music"></i></div>
                <h4>Live Entertainment</h4>
                <p>Classical nadaswaram, live band, DJs, and curated playlists for every part of your celebration.</p>
              </div>
            </div>
            <div class="col-6">
              <div class="service-card service-card-dark">
                <div class="service-icon"><i class="fas fa-camera"></i></div>
                <h4>Photography & Film</h4>
                <p>Cinematic storytelling by our in-house team — preserving your legacy in stunning imagery.</p>
              </div>
            </div>
            <div class="col-6">
              <div class="service-card">
                <div class="service-icon"><i class="fas fa-spa"></i></div>
                <h4>Floral & Décor</h4>
                <p>Bespoke floral installations, mandap designs, and themed décor from a dedicated art team.</p>
              </div>
            </div>
            <div class="col-6">
              <div class="service-card">
                <div class="service-icon"><i class="fas fa-car"></i></div>
                <h4>Bridal Transport</h4>
                <p>Vintage cars, decorated SUVs, or horse carriages — arrive in unforgettable style.</p>
              </div>
            </div>
            <div class="col-6">
              <div class="service-card service-card-dark">
                <div class="service-icon"><i class="fas fa-concierge-bell"></i></div>
                <h4>Dedicated Coordinator</h4>
                <p>Your personal wedding manager handles every detail from booking to your final goodbye.</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>

   GALLERY 
  <section class="gallery-section section-pad" id="gallery">
    <div class="container-fluid px-4">
      <div class="section-header text-center mb-5">
        <p class="section-eyebrow reveal-up">Moments Captured</p>
        <h2 class="section-title reveal-up delay-1">A Glimpse of <em>Memories Made</em></h2>
      </div>
      <div class="gallery-grid reveal-up delay-2">
        <div class="gallery-item g-tall">
          <img src="https://images.unsplash.com/photo-1519741497674-611481863552?w=600&q=80" alt="Wedding"/>
          <div class="gallery-overlay"><span>Grand Ballroom Wedding</span></div>
        </div>
        <div class="gallery-item">
          <img src="https://images.unsplash.com/photo-1507504031003-b417219a0fde?w=600&q=80" alt="Wedding"/>
          <div class="gallery-overlay"><span>Garden Ceremony</span></div>
        </div>
        <div class="gallery-item">
          <img src="https://images.unsplash.com/photo-1522673607200-164d1b6ce486?w=600&q=80" alt="Wedding"/>
          <div class="gallery-overlay"><span>Bridal Portraits</span></div>
        </div>
        <div class="gallery-item g-wide">
          <img src="https://images.unsplash.com/photo-1606216794079-73f0b2cfa5a0?w=800&q=80" alt="Wedding Reception"/>
          <div class="gallery-overlay"><span>Royal Palace Reception</span></div>
        </div>
        <div class="gallery-item">
          <img src="https://images.unsplash.com/photo-1532712938310-34cb3982ef74?w=600&q=80" alt="Wedding Details"/>
          <div class="gallery-overlay"><span>Floral Décor</span></div>
        </div>
      </div>
    </div>
  </section>

   TESTIMONIALS 
  <section class="testimonials-section section-pad" id="testimonials">
    <div class="container">
      <div class="section-header text-center mb-5">
        <p class="section-eyebrow reveal-up">Love Stories</p>
        <h2 class="section-title reveal-up delay-1">Couples Who Chose <em>Seraphine</em></h2>
      </div>
      <div class="row g-4">
        <div class="col-lg-4 reveal-up delay-1">
          <div class="testi-card">
            <div class="testi-stars">★★★★★</div>
            <p class="testi-text">"Every single moment was perfect. The Grand Ballroom took our breath away, and the coordinator made sure we didn't worry about a thing."</p>
            <div class="testi-author">
              <div class="testi-avatar">A</div>
              <div>
                <strong>Ananya & Karthik</strong>
                <span>Grand Ballroom · Jan 2025</span>
              </div>
            </div>
          </div>
        </div>
        <div class="col-lg-4 reveal-up delay-2">
          <div class="testi-card testi-card-featured">
            <div class="testi-stars">★★★★★</div>
            <p class="testi-text">"The Garden Pavilion was beyond magical. Our guests still talk about how breathtaking it was. Seraphine turned our dream into reality."</p>
            <div class="testi-author">
              <div class="testi-avatar">P</div>
              <div>
                <strong>Priya & Rohan</strong>
                <span>Garden Pavilion · Mar 2025</span>
              </div>
            </div>
          </div>
        </div>
        <div class="col-lg-4 reveal-up delay-3">
          <div class="testi-card">
            <div class="testi-stars">★★★★★</div>
            <p class="testi-text">"We had 900 guests at the Royal Palace Hall — every detail was flawless. The catering, décor, coordination — simply world-class."</p>
            <div class="testi-author">
              <div class="testi-avatar">M</div>
              <div>
                <strong>Meera & Arjun</strong>
                <span>Royal Palace Hall · Nov 2024</span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>

   BOOKING FORM 
  <section class="booking-section section-pad" id="booking">
    <div class="container">
      <div class="row g-0 booking-card">
        <div class="col-lg-5 booking-left">
          <div class="booking-left-inner">
            <p class="section-eyebrow light">Start Your Journey</p>
            <h2 class="booking-title">Reserve Your <em>Perfect Day</em></h2>
            <p>Fill in your details and our wedding coordinator will contact you within 24 hours to discuss your vision.</p>
            <div class="booking-contact-info mt-4">
              <div class="contact-item">
                <i class="fas fa-phone"></i>
                <span>+91 98765 43210</span>
              </div>
              <div class="contact-item">
                <i class="fas fa-envelope"></i>
                <span>hello@seraphine.in</span>
              </div>
              <div class="contact-item">
                <i class="fas fa-map-marker-alt"></i>
                <span>Anna Nagar, Chennai, Tamil Nadu</span>
              </div>
            </div>
          </div>
        </div>
        <div class="col-lg-7 booking-right">
          <form class="booking-form" id="bookingForm" novalidate>
            <div class="row g-3">
              <div class="col-md-6">
                <div class="form-group-custom">
                  <label>Bride's Name</label>
                  <input type="text" class="form-control-custom" placeholder="Enter name" required/>
                </div>
              </div>
              <div class="col-md-6">
                <div class="form-group-custom">
                  <label>Groom's Name</label>
                  <input type="text" class="form-control-custom" placeholder="Enter name" required/>
                </div>
              </div>
              <div class="col-md-6">
                <div class="form-group-custom">
                  <label>Email Address</label>
                  <input type="email" class="form-control-custom" placeholder="your@email.com" required/>
                </div>
              </div>
              <div class="col-md-6">
                <div class="form-group-custom">
                  <label>Phone Number</label>
                  <input type="tel" class="form-control-custom" placeholder="+91 XXXXX XXXXX" required/>
                </div>
              </div>
              <div class="col-md-6">
                <div class="form-group-custom">
                  <label>Wedding Date</label>
                  <input type="date" class="form-control-custom" required/>
                </div>
              </div>
              <div class="col-md-6">
                <div class="form-group-custom">
                  <label>Expected Guests</label>
                  <select class="form-control-custom">
                    <option value="">Select count</option>
                    <option>Below 100</option>
                    <option>100 – 300</option>
                    <option>300 – 600</option>
                    <option>600 – 1000</option>
                    <option>1000+</option>
                  </select>
                </div>
              </div>
              <div class="col-12">
                <div class="form-group-custom">
                  <label>Preferred Hall</label>
                  <select class="form-control-custom">
                    <option value="">Select a hall</option>
                    <option>Grand Ballroom</option>
                    <option>Garden Pavilion</option>
                    <option>Royal Palace Hall</option>
                    <option>Rooftop Terrace</option>
                    <option>Crystal Chapel</option>
                    <option>Lakeside Gazebo</option>
                  </select>
                </div>
              </div>
              <div class="col-12">
                <div class="form-group-custom">
                  <label>Special Requests</label>
                  <textarea class="form-control-custom" rows="3" placeholder="Tell us about your dream wedding..."></textarea>
                </div>
              </div>
              <div class="col-12">
                <button type="submit" class="btn-submit" id="submitBtn">
                  <span class="btn-text">Send Booking Request</span>
                  <span class="btn-icon"><i class="fas fa-arrow-right"></i></span>
                </button>
              </div>
            </div>
          </form>
          <div class="form-success" id="formSuccess">
            <div class="success-icon">✦</div>
            <h3>Thank You!</h3>
            <p>Your booking request has been received. Our coordinator will reach out within 24 hours.</p>
          </div>
        </div>
      </div>
    </div>
  </section>-->

  <!-- FOOTER -->
  <footer class="site-footer">
<!--    <div class="container">-->
<!--      <div class="row align-items-center">
        <div class="col-md-4">
          <div class="footer-brand">
            <span class="brand-icon">✦</span> JB
          </div>
          <p class="footer-tagline">Sanju Maa</p>
        </div>
        <div class="col-md-4 text-center">
          <div class="footer-links">
            <a href="#halls">Halls</a>
            <a href="#services">Services</a>
            <a href="#gallery">Gallery</a>
            <a href="#booking">Book</a>
          </div>
        </div>
        <div class="col-md-4 text-md-end">
          <div class="footer-social">
            <a href="#"><i class="fab fa-instagram"></i></a>
            <a href="#"><i class="fab fa-facebook"></i></a>
            <a href="#"><i class="fab fa-youtube"></i></a>
            <a href="#"><i class="fab fa-pinterest"></i></a>
          </div>
        </div>
      </div>-->
      <div class="footer-bottom">
        <p>© 2026 Sanju Wedding Hall. Cuddalore, Tamil Nadu.</p>
      </div>
<!--    </div>-->
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  <script src="js/Script.js"></script>
</body>
</html>

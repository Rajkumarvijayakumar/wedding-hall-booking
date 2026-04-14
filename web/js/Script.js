/* ============================================
   SERAPHINE — WEDDING HALL BOOKING SCRIPTS
   Pure Animation & Interaction (No Validation)
   ============================================ */

document.addEventListener('DOMContentLoaded', () => {

  /* ==============================
     1. CUSTOM CURSOR
  ============================== */
  const cursor = {
    x: window.innerWidth / 2,
    y: window.innerHeight / 2
  };

  document.addEventListener('mousemove', (e) => {
    cursor.x = e.clientX;
    cursor.y = e.clientY;
    document.body.style.setProperty('--cx', cursor.x + 'px');
    document.body.style.setProperty('--cy', cursor.y + 'px');
  });


  /* ==============================
     2. NAVBAR SCROLL EFFECT
  ============================== */
  const nav = document.getElementById('mainNav');

  const handleScroll = () => {
    if (window.scrollY > 60) {
      nav.classList.add('scrolled');
    } else {
      nav.classList.remove('scrolled');
    }
  };

  window.addEventListener('scroll', handleScroll, { passive: true });
  handleScroll();


  /* ==============================
     3. FALLING PETALS ANIMATION
  ============================== */
  const petalsContainer = document.getElementById('petals');
  const petalSymbols = ['✿', '❀', '✾', '❁', '꽃', '✤', '✻'];

  function createPetal() {
    const petal = document.createElement('div');
    petal.className = 'petal';
    petal.textContent = petalSymbols[Math.floor(Math.random() * petalSymbols.length)];

    const startX = Math.random() * 100;
    const duration = 8 + Math.random() * 10;
    const delay = Math.random() * 10;
    const size = 10 + Math.random() * 10;

    petal.style.cssText = `
      left: ${startX}%;
      font-size: ${size}px;
      animation-duration: ${duration}s;
      animation-delay: ${delay}s;
    `;

    petalsContainer.appendChild(petal);

    // Remove petal after animation to avoid DOM bloat
    setTimeout(() => {
      if (petal.parentNode) petal.parentNode.removeChild(petal);
    }, (duration + delay) * 1000);
  }

  // Create initial petals
  for (let i = 0; i < 18; i++) {
    createPetal();
  }

  // Keep generating petals
  setInterval(createPetal, 900);


  /* ==============================
     4. SCROLL REVEAL ANIMATIONS
  ============================== */
  const revealElements = document.querySelectorAll(
    '.reveal-up, .reveal-left, .reveal-right'
  );

  const revealObserver = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add('visible');
          revealObserver.unobserve(entry.target);
        }
      });
    },
    {
      threshold: 0.1,
      rootMargin: '0px 0px -60px 0px'
    }
  );

  revealElements.forEach((el) => revealObserver.observe(el));


  /* ==============================
     5. COUNTER ANIMATION (HERO STATS)
  ============================== */
  const counters = document.querySelectorAll('.stat-num');

  function animateCounter(el) {
    const target = parseInt(el.dataset.target, 10);
    const duration = 2000;
    const step = target / (duration / 16);
    let current = 0;

    const interval = setInterval(() => {
      current += step;
      if (current >= target) {
        current = target;
        clearInterval(interval);
      }
      el.textContent = Math.floor(current).toLocaleString();
    }, 16);
  }

  const counterObserver = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          animateCounter(entry.target);
          counterObserver.unobserve(entry.target);
        }
      });
    },
    { threshold: 0.5 }
  );

  counters.forEach((counter) => counterObserver.observe(counter));


  /* ==============================
     6. SMOOTH SCROLL FOR NAV LINKS
  ============================== */
  document.querySelectorAll('a[href^="#"]').forEach((anchor) => {
    anchor.addEventListener('click', (e) => {
      const targetId = anchor.getAttribute('href');
      if (targetId === '#') return;

      const target = document.querySelector(targetId);
      if (!target) return;

      e.preventDefault();

      const offset = 80;
      const top = target.getBoundingClientRect().top + window.scrollY - offset;

      window.scrollTo({ top, behavior: 'smooth' });

      // Close mobile nav if open
      const navCollapse = document.getElementById('navMenu');
      if (navCollapse && navCollapse.classList.contains('show')) {
        const bsCollapse = bootstrap.Collapse.getInstance(navCollapse);
        if (bsCollapse) bsCollapse.hide();
      }
    });
  });


  /* ==============================
     7. HALL CARDS PARALLAX TILT
  ============================== */
  const hallCards = document.querySelectorAll('.hall-card');

  hallCards.forEach((card) => {
    card.addEventListener('mousemove', (e) => {
      const rect = card.getBoundingClientRect();
      const x = e.clientX - rect.left;
      const y = e.clientY - rect.top;
      const centerX = rect.width / 2;
      const centerY = rect.height / 2;

      const rotateX = ((y - centerY) / centerY) * -4;
      const rotateY = ((x - centerX) / centerX) * 4;

      card.style.transform = `translateY(-8px) perspective(1000px) rotateX(${rotateX}deg) rotateY(${rotateY}deg)`;
    });

    card.addEventListener('mouseleave', () => {
      card.style.transform = '';
      card.style.transition = 'transform 0.5s ease, box-shadow 0.4s ease';
      setTimeout(() => (card.style.transition = ''), 500);
    });
  });


  /* ==============================
     8. GALLERY ITEM ENTRANCE STAGGER
  ============================== */
  const galleryItems = document.querySelectorAll('.gallery-item');

  const galleryObserver = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry, i) => {
        if (entry.isIntersecting) {
          setTimeout(() => {
            entry.target.style.opacity = '1';
            entry.target.style.transform = 'translateY(0)';
          }, i * 100);
          galleryObserver.unobserve(entry.target);
        }
      });
    },
    { threshold: 0.1 }
  );

  galleryItems.forEach((item) => {
    item.style.opacity = '0';
    item.style.transform = 'translateY(30px)';
    item.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
    galleryObserver.observe(item);
  });


  /* ==============================
     9. SERVICE CARDS HOVER RIPPLE
  ============================== */
  const serviceCards = document.querySelectorAll('.service-card');

  serviceCards.forEach((card) => {
    card.addEventListener('click', (e) => {
      const rect = card.getBoundingClientRect();
      const x = e.clientX - rect.left;
      const y = e.clientY - rect.top;

      const ripple = document.createElement('div');
      ripple.style.cssText = `
        position: absolute;
        width: 4px;
        height: 4px;
        background: rgba(201, 168, 76, 0.4);
        border-radius: 50%;
        top: ${y}px;
        left: ${x}px;
        transform: scale(0);
        animation: rippleEffect 0.6s ease-out forwards;
        pointer-events: none;
        z-index: 0;
      `;

      card.style.position = 'relative';
      card.style.overflow = 'hidden';
      card.appendChild(ripple);

      setTimeout(() => ripple.remove(), 700);
    });
  });

  // Ripple keyframe injection
  const rippleStyle = document.createElement('style');
  rippleStyle.textContent = `
    @keyframes rippleEffect {
      to { transform: scale(80); opacity: 0; }
    }
  `;
  document.head.appendChild(rippleStyle);


  /* ==============================
     10. BOOKING FORM SUBMIT ANIMATION
  ============================== */
  const bookingForm = document.getElementById('bookingForm');
  const formSuccess = document.getElementById('formSuccess');
  const submitBtn = document.getElementById('submitBtn');

  if (bookingForm) {
    bookingForm.addEventListener('submit', (e) => {
      e.preventDefault();

      // Animate button
      submitBtn.style.transition = 'transform 0.2s ease';
      submitBtn.style.transform = 'scale(0.96)';

      setTimeout(() => {
        submitBtn.style.transform = 'scale(1)';
      }, 200);

      // Simulate loading
      submitBtn.innerHTML = `<span class="btn-text">Sending...</span>`;
      submitBtn.disabled = true;

      setTimeout(() => {
        // Fade out form
        bookingForm.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
        bookingForm.style.opacity = '0';
        bookingForm.style.transform = 'translateY(-20px)';

        setTimeout(() => {
          bookingForm.style.display = 'none';
          formSuccess.style.display = 'block';
          formSuccess.style.opacity = '0';
          formSuccess.style.transform = 'translateY(20px)';
          formSuccess.style.transition = 'opacity 0.5s ease, transform 0.5s ease';

          requestAnimationFrame(() => {
            formSuccess.style.opacity = '1';
            formSuccess.style.transform = 'translateY(0)';
          });
        }, 500);
      }, 1500);
    });
  }


  /* ==============================
     11. TESTIMONIALS CARD GLOW
  ============================== */
  const testiCards = document.querySelectorAll('.testi-card');

  testiCards.forEach((card) => {
    card.addEventListener('mousemove', (e) => {
      const rect = card.getBoundingClientRect();
      const x = ((e.clientX - rect.left) / rect.width) * 100;
      const y = ((e.clientY - rect.top) / rect.height) * 100;

      card.style.background = card.classList.contains('testi-card-featured')
        ? `radial-gradient(circle at ${x}% ${y}%, rgba(201,168,76,0.12), var(--deep) 70%)`
        : `radial-gradient(circle at ${x}% ${y}%, rgba(201,168,76,0.06), #fff 70%)`;
    });

    card.addEventListener('mouseleave', () => {
      card.style.background = '';
    });
  });


  /* ==============================
     12. ACTIVE NAV LINK ON SCROLL
  ============================== */
  const sections = document.querySelectorAll('section[id]');
  const navLinks = document.querySelectorAll('.nav-link');

  const sectionObserver = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          const id = entry.target.id;
          navLinks.forEach((link) => {
            link.classList.remove('active-nav');
            if (link.getAttribute('href') === `#${id}`) {
              link.classList.add('active-nav');
            }
          });
        }
      });
    },
    { threshold: 0.4 }
  );

  sections.forEach((s) => sectionObserver.observe(s));

  // Style active nav link
  const activeNavStyle = document.createElement('style');
  activeNavStyle.textContent = `
    .nav-link.active-nav { color: var(--gold) !important; }
    .nav-link.active-nav::after { width: 100%; }
  `;
  document.head.appendChild(activeNavStyle);


  /* ==============================
     13. PAGE LOAD ENTRANCE
  ============================== */
  document.body.style.opacity = '0';
  document.body.style.transition = 'opacity 0.6s ease';

  window.addEventListener('load', () => {
    document.body.style.opacity = '1';
  });

});
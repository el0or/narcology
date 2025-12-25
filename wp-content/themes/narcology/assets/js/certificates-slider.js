window.addEventListener('DOMContentLoaded', () => {
    const certificatesSwiperEl = document.querySelector('.certificatesSwiper');

    if (!certificatesSwiperEl) return;

    let certificatesSwiper = null;
    let originalSlidesData = null;

    function initCertificatesSwiper() {
        if (certificatesSwiper) {
            certificatesSwiper.destroy(true, true);
            certificatesSwiper = null;
        }

        const wrapper = document.querySelector('.certificatesSwiper .swiper-wrapper');
        if (!wrapper) return;

        if (!originalSlidesData) {
            const slides = Array.from(wrapper.querySelectorAll('.swiper-slide'));
            originalSlidesData = slides.map((slide) => slide.outerHTML);
        }

        const originalCount = originalSlidesData.length;
        if (originalCount === 0) return;

        let minSlidesForLoop = 5;
        if (window.innerWidth <= 768) {
            minSlidesForLoop = 3;
        } else if (window.innerWidth <= 992) {
            minSlidesForLoop = 4;
        }

        wrapper.innerHTML = '';

        if (originalCount < minSlidesForLoop) {
            const copiesNeeded = Math.ceil(minSlidesForLoop / originalCount);
            for (let i = 0; i < copiesNeeded; i++) {
                originalSlidesData.forEach((slideHTML) => {
                    const tempDiv = document.createElement('div');
                    tempDiv.innerHTML = slideHTML;
                    wrapper.appendChild(tempDiv.firstElementChild);
                });
            }
        } else {
            originalSlidesData.forEach((slideHTML) => {
                const tempDiv = document.createElement('div');
                tempDiv.innerHTML = slideHTML;
                wrapper.appendChild(tempDiv.firstElementChild);
            });
        }

        let slidesPerView = 4;
        let spaceBetween = 30;
        let centeredSlides = false;

        if (window.innerWidth > 1200) {
            slidesPerView = 4;
            spaceBetween = 30;
        } else if (window.innerWidth > 992) {
            slidesPerView = 3;
            spaceBetween = 30;
        } else if (window.innerWidth > 768) {
            slidesPerView = 2;
            spaceBetween = 30;
        } else {
            slidesPerView = 1;
            spaceBetween = 20;
            centeredSlides = true;
        }

        // === Основная инициализация Swiper ===
        certificatesSwiper = new Swiper('.certificatesSwiper', {
            slidesPerView: slidesPerView,
            spaceBetween: spaceBetween,
            centeredSlides: centeredSlides,
            loop: true,
            speed: 500,
            grabCursor: true,
            navigation: {
                nextEl: '.certificates-swiper-button-next',
                prevEl: '.certificates-swiper-button-prev',
            },
            breakpoints: {
                320: {
                    slidesPerView: 1,
                    spaceBetween: 20,
                    centeredSlides: true,
                    loop: true,
                },
                769: {
                    slidesPerView: 2,
                    spaceBetween: 20,
                    centeredSlides: false,
                    loop: true,
                },
                993: {
                    slidesPerView: 3,
                    spaceBetween: 30,
                    centeredSlides: false,
                    loop: true,
                },
                1201: {
                    slidesPerView: 4,
                    spaceBetween: 30,
                    centeredSlides: false,
                    loop: true,
                },
            },
        });
    }

    initCertificatesSwiper();

    let resizeTimer;
    window.addEventListener('resize', () => {
        clearTimeout(resizeTimer);
        resizeTimer = setTimeout(() => {
            initCertificatesSwiper();
        }, 250);
    });
});

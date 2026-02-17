window.addEventListener('DOMContentLoaded', () => {
    const articlesSwiperEl = document.querySelector('.articlesSwiper');

    if (!articlesSwiperEl) {
        return;
    }

    let articlesSwiper = null;
    let originalSlidesData = null;

    function initArticlesSwiper() {
        if (articlesSwiper) {
            articlesSwiper.destroy(true, true);
            articlesSwiper = null;
        }

        const wrapper = document.querySelector('.articlesSwiper .swiper-wrapper');
        if (!wrapper) {
            return;
        }

        if (!originalSlidesData) {
            const slides = Array.from(wrapper.querySelectorAll('.swiper-slide'));
            originalSlidesData = slides.map((slide) => slide.outerHTML);
        }

        const originalCount = originalSlidesData.length;

        if (originalCount === 0) {
            return;
        }

        let minSlidesForLoop = 5;
        if (window.innerWidth <= 768) {
            minSlidesForLoop = 3;
        } else if (window.innerWidth <= 1200) {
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
        let spaceBetween = 24;
        let centeredSlides = false;

        if (window.innerWidth > 1200) {
            slidesPerView = 4;
        } else if (window.innerWidth > 768) {
            slidesPerView = 2;
        } else {
            slidesPerView = 1;
            centeredSlides = true;
        }

        articlesSwiper = new Swiper('.articlesSwiper', {
            slidesPerView: slidesPerView,
            spaceBetween: spaceBetween,
            centeredSlides: centeredSlides,
            loop: true,
            speed: 500,
            autoplay: {
                delay: 2000,
                disableOnInteraction: false,
                pauseOnMouseEnter: true,
            },
            navigation: {
                nextEl: '.articles-swiper-button-next',
                prevEl: '.articles-swiper-button-prev',
            },
            breakpoints: {
                320: {
                    slidesPerView: 1,
                    spaceBetween: 16,
                    centeredSlides: true,
                    loop: true,
                },
                769: {
                    slidesPerView: 2,
                    spaceBetween: 24,
                    centeredSlides: false,
                    loop: true,
                },
                1201: {
                    slidesPerView: 4,
                    spaceBetween: 24,
                    centeredSlides: false,
                    loop: true,
                },
            },
            on: {
                init(swiper) {
                    updateNavigationButtons(swiper);
                },
                slideChange(swiper) {
                    updateNavigationButtons(swiper);
                },
            },
        });
    }

    function updateNavigationButtons(swiper) {
        const prevBtns = document.querySelectorAll('.articles-swiper-button-prev');
        const nextBtns = document.querySelectorAll('.articles-swiper-button-next');

        if (swiper.params.loop) {
            prevBtns.forEach((btn) => {
                btn.disabled = false;
            });
            nextBtns.forEach((btn) => {
                btn.disabled = false;
            });
        } else {
            const isBeginning = swiper.isBeginning;
            const isEnd = swiper.isEnd;

            prevBtns.forEach((btn) => {
                btn.disabled = isBeginning;
            });

            nextBtns.forEach((btn) => {
                btn.disabled = isEnd;
            });
        }
    }

    initArticlesSwiper();

    let resizeTimer;
    window.addEventListener('resize', () => {
        clearTimeout(resizeTimer);
        resizeTimer = setTimeout(() => {
            initArticlesSwiper();
        }, 250);
    });
});

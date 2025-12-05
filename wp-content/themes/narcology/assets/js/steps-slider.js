window.addEventListener('DOMContentLoaded', () => {
    const stepsSwiperEl = document.querySelector('.stepsSwiper');

    if (!stepsSwiperEl) {
        return;
    }

    let stepsSwiper = null;
    let originalSlidesData = null;

    function initStepsSwiper() {
        if (window.innerWidth >= 1024) {
            if (stepsSwiper) {
                stepsSwiper.destroy(true, true);
                stepsSwiper = null;
            }

            const wrapper = document.querySelector('.stepsSwiper .swiper-wrapper');
            if (wrapper && wrapper.classList.contains('swiper-wrapper')) {
                const slides = Array.from(wrapper.querySelectorAll('.swiper-slide'));
                slides.forEach((slide) => {
                    const card = slide.querySelector('.step-card');
                    if (card) {
                        slide.parentNode.insertBefore(card, slide);
                        slide.remove();
                    }
                });
                wrapper.classList.remove('swiper-wrapper');
                wrapper.classList.add('steps');
            }

            const swiperContainer = document.querySelector('.stepsSwiper');
            if (swiperContainer) {
                swiperContainer.classList.remove(
                    'swiper',
                    'swiper-initialized',
                    'swiper-horizontal',
                    'swiper-backface-hidden'
                );
                swiperContainer.style.overflow = 'visible';
            }

            return;
        }

        const swiperContainer = document.querySelector('.stepsSwiper');
        if (swiperContainer && !swiperContainer.classList.contains('swiper')) {
            swiperContainer.classList.add('swiper');
            swiperContainer.style.overflow = 'hidden';
        }

        if (stepsSwiper) {
            stepsSwiper.destroy(true, true);
            stepsSwiper = null;
        }

        const wrapper = document.querySelector('.stepsSwiper .swiper-wrapper');
        if (!wrapper) {
            return;
        }

        if (!wrapper.classList.contains('swiper-wrapper')) {
            wrapper.classList.add('swiper-wrapper');
        }

        if (!originalSlidesData) {
            const slides = Array.from(wrapper.querySelectorAll('.swiper-slide'));
            if (slides.length === 0) {
                const cards = Array.from(wrapper.querySelectorAll('.step-card'));
                if (cards.length > 0) {
                    cards.forEach((card) => {
                        const slide = document.createElement('div');
                        slide.className = 'swiper-slide';
                        card.parentNode.insertBefore(slide, card);
                        slide.appendChild(card);
                    });
                    const newSlides = Array.from(wrapper.querySelectorAll('.swiper-slide'));
                    originalSlidesData = newSlides.map((slide) => slide.outerHTML);
                } else {
                    return;
                }
            } else {
                originalSlidesData = slides.map((slide) => slide.outerHTML);
            }
        }

        const originalCount = originalSlidesData.length;

        if (originalCount === 0) {
            return;
        }

        stepsSwiper = new Swiper('.stepsSwiper', {
            slidesPerView: 1,
            spaceBetween: 16,
            centeredSlides: true,
            loop: false,
            speed: 500,
            touchEventsTarget: 'container',
            simulateTouch: true,
            allowTouchMove: true,
            touchRatio: 1,
            touchAngle: 45,
            grabCursor: true,
            watchOverflow: true,
            navigation: {
                nextEl: '.steps-swiper-button-next',
                prevEl: '.steps-swiper-button-prev',
            },
            breakpoints: {
                320: {
                    slidesPerView: 1,
                    spaceBetween: 16,
                    centeredSlides: true,
                    loop: false,
                    simulateTouch: true,
                    allowTouchMove: true,
                },
                600: {
                    slidesPerView: 2,
                    spaceBetween: 20,
                    centeredSlides: false,
                    loop: false,
                    simulateTouch: true,
                    allowTouchMove: true,
                },
            },
            on: {
                init(swiper) {
                    updateNavigationButtons(swiper);
                    swiper.update();
                },
                slideChange(swiper) {
                    updateNavigationButtons(swiper);
                },
                resize(swiper) {
                    swiper.update();
                },
            },
        });
    }

    function updateNavigationButtons(swiper) {
        const prevBtns = document.querySelectorAll('.steps-swiper-button-prev');
        const nextBtns = document.querySelectorAll('.steps-swiper-button-next');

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

    initStepsSwiper();

    let resizeTimer;
    window.addEventListener('resize', () => {
        clearTimeout(resizeTimer);
        resizeTimer = setTimeout(() => {
            initStepsSwiper();
        }, 250);
    });
});

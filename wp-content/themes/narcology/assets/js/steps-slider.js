// Инициализация Swiper для слайдера этапов
window.addEventListener('DOMContentLoaded', () => {
    const stepsSwiperEl = document.querySelector('.stepsSwiper');

    if (!stepsSwiperEl) {
        return;
    }

    let stepsSwiper = null;
    let originalSlidesData = null; // Сохраняем оригинальные слайды

    function initStepsSwiper() {
        // На экранах >= 1024px отключаем Swiper и восстанавливаем обычный grid
        if (window.innerWidth >= 1024) {
            // Уничтожаем Swiper если он был инициализирован
            if (stepsSwiper) {
                stepsSwiper.destroy(true, true);
                stepsSwiper = null;
            }

            const wrapper = document.querySelector('.stepsSwiper .swiper-wrapper');
            if (wrapper && wrapper.classList.contains('swiper-wrapper')) {
                // Восстанавливаем оригинальную структуру - убираем swiper-slide обертки
                const slides = Array.from(wrapper.querySelectorAll('.swiper-slide'));
                slides.forEach((slide) => {
                    const card = slide.querySelector('.step-card');
                    if (card) {
                        // Перемещаем карточку из слайда напрямую в wrapper
                        slide.parentNode.insertBefore(card, slide);
                        slide.remove();
                    }
                });
                // Убираем класс swiper-wrapper, чтобы вернуть обычный .steps
                wrapper.classList.remove('swiper-wrapper');
                wrapper.classList.add('steps');
            }

            // Убираем классы Swiper с контейнера, чтобы он работал как обычный div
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

            return; // Не инициализируем Swiper на больших экранах
        }

        // Для мобильных возвращаем классы Swiper если их нет
        const swiperContainer = document.querySelector('.stepsSwiper');
        if (swiperContainer && !swiperContainer.classList.contains('swiper')) {
            swiperContainer.classList.add('swiper');
            swiperContainer.style.overflow = 'hidden';
        }

        // Уничтожаем предыдущий экземпляр, если существует
        if (stepsSwiper) {
            stepsSwiper.destroy(true, true);
            stepsSwiper = null;
        }

        const wrapper = document.querySelector('.stepsSwiper .swiper-wrapper');
        if (!wrapper) {
            return;
        }

        // Восстанавливаем swiper-wrapper класс если он был удален
        if (!wrapper.classList.contains('swiper-wrapper')) {
            wrapper.classList.add('swiper-wrapper');
        }

        // Сохраняем оригинальные слайды при первой инициализации
        if (!originalSlidesData) {
            const slides = Array.from(wrapper.querySelectorAll('.swiper-slide'));
            if (slides.length === 0) {
                // Если слайдов нет, оборачиваем карточки в слайды
                const cards = Array.from(wrapper.querySelectorAll('.step-card'));
                if (cards.length > 0) {
                    // Оборачиваем карточки в слайды
                    cards.forEach((card) => {
                        const slide = document.createElement('div');
                        slide.className = 'swiper-slide';
                        card.parentNode.insertBefore(slide, card);
                        slide.appendChild(card);
                    });
                    const newSlides = Array.from(wrapper.querySelectorAll('.swiper-slide'));
                    originalSlidesData = newSlides.map((slide) => slide.outerHTML);
                } else {
                    return; // Нет слайдов для инициализации
                }
            } else {
                originalSlidesData = slides.map((slide) => slide.outerHTML);
            }
        }

        const originalCount = originalSlidesData.length;

        if (originalCount === 0) {
            return;
        }

        // Инициализируем Swiper без loop, чтобы избежать мигания
        // Используем breakpoints для автоматического определения количества слайдов
        stepsSwiper = new Swiper('.stepsSwiper', {
            slidesPerView: 1, // Значение по умолчанию для мобильных
            spaceBetween: 16,
            centeredSlides: true,
            loop: false, // Loop отключен, чтобы избежать мигания
            speed: 500,
            // Включаем touch-свайп для мобильных устройств
            touchEventsTarget: 'container',
            simulateTouch: true,
            allowTouchMove: true,
            touchRatio: 1,
            touchAngle: 45,
            grabCursor: true,
            watchOverflow: true, // Следим за переполнением контейнера
            // Автопрокрутка временно отключена
            // autoplay: {
            //     delay: 3000,
            //     disableOnInteraction: false,
            //     pauseOnMouseEnter: true,
            // },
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
                // На 1024px и выше Swiper не используется, используется обычный grid
            },
            on: {
                init(swiper) {
                    updateNavigationButtons(swiper);
                    // Принудительно обновляем параметры после инициализации
                    swiper.update();
                },
                slideChange(swiper) {
                    updateNavigationButtons(swiper);
                },
                resize(swiper) {
                    // Обновляем при изменении размера окна
                    swiper.update();
                },
            },
        });
    }

    function updateNavigationButtons(swiper) {
        const prevBtns = document.querySelectorAll('.steps-swiper-button-prev');
        const nextBtns = document.querySelectorAll('.steps-swiper-button-next');

        // При включенном loop кнопки всегда активны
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

    // Инициализация при загрузке
    initStepsSwiper();

    // Переинициализация при изменении размера окна
    let resizeTimer;
    window.addEventListener('resize', () => {
        clearTimeout(resizeTimer);
        resizeTimer = setTimeout(() => {
            initStepsSwiper();
        }, 250);
    });
});

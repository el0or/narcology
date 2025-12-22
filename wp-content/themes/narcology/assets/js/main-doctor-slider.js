window.addEventListener('DOMContentLoaded', () => {
    // Небольшая задержка для полной загрузки стилей
    setTimeout(() => {
        const sliderEl = document.querySelector('.main-doctor-docs .certificatesSwiper');

        if (!sliderEl) return;

        // Принудительно убираем grid стили
        const docsContainer = document.querySelector('.main-doctor-docs');
        if (docsContainer) {
            docsContainer.style.display = 'block';
            docsContainer.style.width = '100%';
            docsContainer.style.maxWidth = '100%';
        }

        const swiperInstance = new Swiper(sliderEl, {
            slidesPerView: 4,
            spaceBetween: 10,
            loop: true,
            speed: 500,
            grabCursor: true,
            observer: true, // следит за изменениями DOM
            observeParents: true, // следит за изменениями родителей
            watchOverflow: true, // автоматически отключает если слайдов мало
            breakpoints: {
                320: {
                    slidesPerView: 1,
                    spaceBetween: 10,
                },
                501: {
                    slidesPerView: 2,
                    spaceBetween: 10,
                },
                769: {
                    slidesPerView: 3,
                    spaceBetween: 10,
                },
                1201: {
                    slidesPerView: 4,
                    spaceBetween: 10,
                },
            },
            on: {
                init: function() {
                    // Принудительный пересчёт после инициализации
                    this.update();
                }
            }
        });

        // Пересчёт при ресайзе
        let resizeTimer;
        window.addEventListener('resize', () => {
            clearTimeout(resizeTimer);
            resizeTimer = setTimeout(() => {
                if (swiperInstance) {
                    swiperInstance.update();
                }
            }, 250);
        });
    }, 100);
});

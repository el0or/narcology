// Инициализация Swiper для слайдера сертификатов
window.addEventListener('DOMContentLoaded', () => {
    const certificatesSwiperEl = document.querySelector('.certificatesSwiper');

    if (!certificatesSwiperEl) {
        return;
    }

    let certificatesSwiper = null;
    let originalSlidesData = null; // Сохраняем оригинальные слайды

    function initCertificatesSwiper() {
        // Уничтожаем предыдущий экземпляр, если существует
        if (certificatesSwiper) {
            certificatesSwiper.destroy(true, true);
            certificatesSwiper = null;
        }

        const wrapper = document.querySelector('.certificatesSwiper .swiper-wrapper');
        if (!wrapper) {
            return;
        }

        // Сохраняем оригинальные слайды при первой инициализации
        if (!originalSlidesData) {
            const slides = Array.from(wrapper.querySelectorAll('.swiper-slide'));
            originalSlidesData = slides.map((slide) => slide.outerHTML);
        }

        const originalCount = originalSlidesData.length;

        if (originalCount === 0) {
            return;
        }

        // Определяем минимальное количество слайдов для loop в зависимости от размера экрана
        let minSlidesForLoop = 5; // Для десктопа (4 видимых + 1 запасной)
        if (window.innerWidth <= 768) {
            minSlidesForLoop = 3; // Для мобильных (1 видимый + 2 запасных)
        } else if (window.innerWidth <= 992) {
            minSlidesForLoop = 4; // Для планшетов (2 видимых + 2 запасных)
        }

        // Очищаем wrapper и добавляем слайды
        wrapper.innerHTML = '';

        // Если слайдов недостаточно, дублируем их
        if (originalCount < minSlidesForLoop) {
            // Дублируем слайды до достижения минимума
            const copiesNeeded = Math.ceil(minSlidesForLoop / originalCount);
            for (let i = 0; i < copiesNeeded; i++) {
                originalSlidesData.forEach((slideHTML) => {
                    const tempDiv = document.createElement('div');
                    tempDiv.innerHTML = slideHTML;
                    wrapper.appendChild(tempDiv.firstElementChild);
                });
            }
        } else {
            // Если слайдов достаточно, просто добавляем оригинальные
            originalSlidesData.forEach((slideHTML) => {
                const tempDiv = document.createElement('div');
                tempDiv.innerHTML = slideHTML;
                wrapper.appendChild(tempDiv.firstElementChild);
            });
        }

        // Определяем количество видимых слайдов в зависимости от ширины экрана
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
            centeredSlides = true; // Центрируем на мобильных
        }

        // Инициализируем Swiper
        certificatesSwiper = new Swiper('.certificatesSwiper', {
            slidesPerView: slidesPerView,
            spaceBetween: spaceBetween,
            centeredSlides: centeredSlides,
            loop: true, // Включаем бесконечный цикл
            speed: 500,
            grabCursor: true,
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

    // Инициализация при загрузке
    initCertificatesSwiper();

    // Переинициализация при изменении размера окна
    let resizeTimer;
    window.addEventListener('resize', () => {
        clearTimeout(resizeTimer);
        resizeTimer = setTimeout(() => {
            initCertificatesSwiper();
        }, 250);
    });
});

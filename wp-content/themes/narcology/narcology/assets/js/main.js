(function () {
    console.log('narcology theme');

    // Применяем стили для слайдера сертификатов на мобильных устройствах
    function initCertificatesSlider() {
        if (window.innerWidth <= 768) {
            const blockSertificates = document.querySelector('.sertificates .block-sertificates');
            if (blockSertificates) {
                blockSertificates.style.cssText = `
          display: flex !important;
          flex-direction: row !important;
          flex-wrap: nowrap !important;
          gap: 0 !important;
          overflow-x: auto !important;
          overflow-y: hidden !important;
          -webkit-overflow-scrolling: touch !important;
          scroll-snap-type: x mandatory !important;
          padding-bottom: 10px !important;
          justify-content: flex-start !important;
          width: 100% !important;
          max-width: 100% !important;
          align-items: stretch !important;
        `;

                const allItems = blockSertificates.querySelectorAll('.block-sertificates-item');
                allItems.forEach((item) => {
                    item.style.cssText = `
            flex-shrink: 0 !important;
            flex-grow: 0 !important;
            scroll-snap-align: start !important;
            min-width: 345px !important;
            max-width: 345px !important;
            width: 345px !important;
            margin-right: 20px !important;
            box-sizing: border-box !important;
          `;

                    const img = item.querySelector('img');
                    if (img) {
                        img.style.cssText = `
              max-width: 345px !important;
              width: 345px !important;
              height: auto !important;
              object-fit: cover !important;
              border-radius: 20px !important;
              display: block !important;
            `;
                    }
                });
            }
        }
    }

    // Инициализация при загрузке
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initCertificatesSlider);
    } else {
        initCertificatesSlider();
    }

    // Инициализация при изменении размера окна
    let resizeTimer;
    window.addEventListener('resize', function () {
        clearTimeout(resizeTimer);
        resizeTimer = setTimeout(initCertificatesSlider, 250);
    });

    // Функциональность слайдера статей
    function initArticlesSlider() {
        const articlesGrid = document.querySelector('.articles__grid');
        const allPrevBtns = document.querySelectorAll('.articles__control--prev');
        const allNextBtns = document.querySelectorAll('.articles__control--next');

        if (!articlesGrid || allPrevBtns.length === 0 || allNextBtns.length === 0) return;

        function updateButtons() {
            const scrollLeft = articlesGrid.scrollLeft;
            const scrollWidth = articlesGrid.scrollWidth;
            const clientWidth = articlesGrid.clientWidth;
            const maxScroll = scrollWidth - clientWidth;

            // Обновляем состояние всех кнопок
            allPrevBtns.forEach((btn) => {
                btn.disabled = scrollLeft <= 0;
            });
            allNextBtns.forEach((btn) => {
                btn.disabled = scrollLeft >= maxScroll - 1;
            });
        }

        function scrollArticles(direction) {
            const cards = articlesGrid.querySelectorAll('.article-card');
            if (cards.length === 0) return;

            // Вычисляем ширину одной карточки с учетом отступов
            const firstCard = cards[0];
            const cardRect = firstCard.getBoundingClientRect();
            const cardWidth = cardRect.width;
            const gap = window.getComputedStyle(articlesGrid).gap;
            const gapValue = gap ? parseInt(gap) : 24;
            const scrollAmount = cardWidth + gapValue;

            if (direction === 'prev') {
                articlesGrid.scrollBy({
                    left: -scrollAmount,
                    behavior: 'smooth',
                });
            } else {
                articlesGrid.scrollBy({
                    left: scrollAmount,
                    behavior: 'smooth',
                });
            }
        }

        // Обработчики для всех кнопок
        allPrevBtns.forEach((btn) => {
            btn.addEventListener('click', () => scrollArticles('prev'));
        });
        allNextBtns.forEach((btn) => {
            btn.addEventListener('click', () => scrollArticles('next'));
        });

        // Обновляем состояние кнопок при прокрутке
        articlesGrid.addEventListener('scroll', updateButtons);

        // Инициализируем состояние кнопок
        updateButtons();

        // Обновляем состояние кнопок при изменении размера окна
        let articlesResizeTimer;
        window.addEventListener('resize', function () {
            clearTimeout(articlesResizeTimer);
            articlesResizeTimer = setTimeout(updateButtons, 250);
        });
    }

    // Инициализация слайдера статей
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initArticlesSlider);
    } else {
        initArticlesSlider();
    }
})();

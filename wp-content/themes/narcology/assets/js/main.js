(function () {
    console.log('narcology theme');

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

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initCertificatesSlider);
    } else {
        initCertificatesSlider();
    }

    let resizeTimer;
    window.addEventListener('resize', function () {
        clearTimeout(resizeTimer);
        resizeTimer = setTimeout(initCertificatesSlider, 250);
    });

    // Слайдер статей теперь использует Swiper (см. articles-slider.js)
})();

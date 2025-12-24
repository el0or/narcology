document.addEventListener('DOMContentLoaded', function() {
    const expandButton = document.querySelector('.doctor-profile__tab-panel[data-panel="documents"] .doctor-profile__button');
    const certificatesSwiper = document.querySelector('.certificatesSwiper');
    let isExpanded = false;
    
    if (expandButton && certificatesSwiper) {
        expandButton.addEventListener('click', function() {
            if (!isExpanded) {
                // РАЗВЕРНУТЬ - показываем все (без изменений)
                const swiperEl = certificatesSwiper.querySelector('.swiper-wrapper');
                if (swiperEl) {
                    swiperEl.style.display = 'grid';
                    swiperEl.style.gridTemplateColumns = 'repeat(auto-fill, minmax(280px, 1fr))';
                    swiperEl.style.gap = 'clamp(16px, 2vw, 24px)';
                    swiperEl.style.transform = 'none';
                }
                
                const allSlides = certificatesSwiper.querySelectorAll('.swiper-slide');
                allSlides.forEach(slide => {
                    slide.style.display = 'block';
                    slide.style.width = '100%';
                    slide.style.marginRight = '0';
                });
                
                certificatesSwiper.classList.add('certificates-grid-view');
                
                expandButton.innerHTML = 'Свернуть';
                expandButton.style.setProperty('--arrow-direction', 'rotate(180deg)');
                isExpanded = true;
            } else {
                // СВЕРНУТЬ - возвращаем слайдер
                const allSlides = certificatesSwiper.querySelectorAll('.swiper-slide');
                const windowWidth = window.innerWidth;
                const slidesToShow = windowWidth <= 768 ? 1 : (windowWidth <= 1024 ? 2 : 4);
                
                // Скрываем лишние слайды
                allSlides.forEach((slide, index) => {
                    if (index >= slidesToShow) {
                        slide.style.display = 'none';
                    }
                });
                
                // Возвращаем wrapper к исходному виду
                const swiperEl = certificatesSwiper.querySelector('.swiper-wrapper');
                if (swiperEl) {
                    swiperEl.style.display = '';
                    swiperEl.style.gridTemplateColumns = '';
                    swiperEl.style.gap = '';
                    swiperEl.style.transform = '';
                }
                
                certificatesSwiper.classList.remove('certificates-grid-view');
                
                // *** КЛЮЧЕВОЕ ИЗМЕНЕНИЕ - уничтожаем старый Swiper ***
                if (certificatesSwiper.swiper) {
                    certificatesSwiper.swiper.destroy(true, true);
                }
                
                // *** ДОБАВИМ ЗАДЕРЖКУ для полной очистки ***
                setTimeout(() => {
                    if (window.Swiper) {
                        new Swiper(certificatesSwiper, {
                            slidesPerView: slidesToShow,
                            spaceBetween: windowWidth <= 768 ? 10 : 30,
                            breakpoints: {
                                320: { slidesPerView: 1, spaceBetween: 10 },
                                768: { slidesPerView: 2, spaceBetween: 20 },
                                1024: { slidesPerView: 4, spaceBetween: 30 }
                            }
                        });
                    }
                }, 100); // Увеличена задержка
                
                expandButton.innerHTML = 'Читать полностью';
                expandButton.style.removeProperty('--arrow-direction');
                isExpanded = false;
            }
        });
    }
});

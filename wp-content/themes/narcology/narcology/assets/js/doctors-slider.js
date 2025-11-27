// сортировка слайдов
const customOrder = [6, 4, 2, 1, 3, 5, 7,];

let swiper = null;
let isTransitioning = false; // Флаг для предотвращения конфликтов

window.addEventListener("DOMContentLoaded", () => {
  const wrapper = document.querySelector(".doctorsSwiper .swiper-wrapper");
  
  if (!wrapper) {
    return;
  }
  
  const slides = Array.from(wrapper.children);
  
  if (slides.length === 0) {
    return;
  }

  // переставляем карточки
  const reordered = customOrder.map(num => slides[num - 1]).filter(Boolean);
  const totalSlides = reordered.length;

  wrapper.innerHTML = "";
  
  // Дублируем слайды для бесшовной прокрутки (3 копии)
  const copies = 3;
  for (let i = 0; i < copies; i++) {
    reordered.forEach(sl => {
      const clone = sl.cloneNode(true);
      wrapper.appendChild(clone);
    });
  }

  // Инициализируем swiper БЕЗ loop, но с большим количеством слайдов
  if (!swiper) {
    swiper = new Swiper(".doctorsSwiper", {
      slidesPerView: "auto",
      centeredSlides: true,
      loop: false, // Отключаем встроенный loop
      spaceBetween: -120,
      speed: 600,
      grabCursor: true,
      slideToClickedSlide: true,
      on: {
        init(sw) {
          // Ставим на среднюю копию
          const startIndex = totalSlides; // начало второй копии
          sw.slideTo(startIndex + 3, 0);
          updateDepthEffect(sw);
        },
        slideChange(sw) {
          updateDepthEffect(sw);
        },
        transitionEnd(sw) {
          // Проверяем границы только после завершения анимации
          if (isTransitioning) return;
          
          const currentIndex = sw.activeIndex;
          const minIndex = totalSlides; // Начало средней копии
          const maxIndex = totalSlides * 2 - 1; // Конец средней копии
          
          let targetIndex = null;
          
          if (currentIndex < minIndex) {
            // Перескок вперед (ближе к началу)
            targetIndex = currentIndex + totalSlides;
          } else if (currentIndex > maxIndex) {
            // Перескок назад (ближе к концу)
            targetIndex = currentIndex - totalSlides;
          }
          
          if (targetIndex !== null) {
            isTransitioning = true;
            // Перескакиваем без анимации для незаметного перехода
            sw.allowSlidePrev = false;
            sw.allowSlideNext = false;
            sw.slideTo(targetIndex, 0); // speed: 0 для мгновенного перехода
            
            setTimeout(() => {
              sw.allowSlidePrev = true;
              sw.allowSlideNext = true;
              isTransitioning = false;
            }, 50);
          }
        },
        click(sw, e) {
          const clicked = sw.clickedSlide;
          if (!clicked) return;

          if (clicked.classList.contains("active")) {
            const link = clicked.querySelector("a");
            if (link && link.getAttribute("href") !== "#") {
              setTimeout(() => {
                window.location.href = link.getAttribute("href");
              }, 500);
            }
          } else {
            sw.slideTo(sw.clickedIndex);
          }
        },
      },
    });
  }
});

// функция визуального эффекта
function updateDepthEffect(swiper) {
  const activeIndex = swiper.activeIndex;
  
  swiper.slides.forEach((slide, i) => {
    const visualOffset = Math.abs(i - activeIndex);
    
    if (visualOffset > 5) {
      slide.style.opacity = 0;
      slide.style.transform = `scale(0.4)`;
      slide.style.zIndex = 0;
      slide.classList.remove("active");
      return;
    }
    
    slide.classList.remove("active");

    const scale = 1 - visualOffset * 0.12;
    const opacity = 1 - visualOffset * 0.15;
    const zIndex = 10 - visualOffset;

    slide.style.transform = `scale(${scale})`;
    slide.style.opacity = opacity;
    slide.style.zIndex = zIndex;

    if (i === activeIndex) {
      slide.classList.add("active");
    }
  });
}
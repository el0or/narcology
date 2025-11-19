// const swiper = new Swiper(".doctorsSwiper", {
//   slidesPerView: "auto",
//   centeredSlides: true,
//   loop: false,
//   spaceBetween: 30,
//   speed: 600,
//   grabCursor: true,
//   slideToClickedSlide: true,
//   initialSlide: 0,
//   breakpoints: {
//     1200: { slidesPerView: 5 },
//     992: { slidesPerView: 4 },
//     768: { slidesPerView: 3 },
//     480: { slidesPerView: 2 },
//     0: { slidesPerView: 1.3 },
//   },
//   on: {
//     init(sw) {
//       updateDepthEffect(sw);
//     },
//     slideChange(sw) {
//       updateDepthEffect(sw);
//     },
//     click(sw, e) {
//       const clicked = sw.clickedSlide;
//       if (!clicked) return;
//       const index = sw.slides.indexOf(clicked);

//       if (clicked.classList.contains("active")) {
//         const link = clicked.querySelector("a");
//         if (link) setTimeout(() => (window.location.href = link.href), 500);
//       } else {
//         sw.slideTo(index);
//       }
//     },
//   },
// });

// function updateDepthEffect(swiper) {
//   const activeIndex = swiper.activeIndex;
//   swiper.slides.forEach((slide, i) => {
//     slide.classList.remove("active");
//     const offset = i - activeIndex;
//     const abs = Math.abs(offset);

//     // обнуляем
//     slide.style.zIndex = 10 - abs;
//     slide.style.transform = `scale(${1 - abs * 0.1}) translateX(${offset * 60}px)`;
//     slide.style.opacity = 1 - abs * 0.2;

//     if (abs === 0) slide.classList.add("active");
//   });
// }

// сортировка слайдов
const customOrder = [6, 4, 2, 1, 3, 5, 7];

window.addEventListener("DOMContentLoaded", () => {
  const wrapper = document.querySelector(".doctorsSwiper .swiper-wrapper");
  const slides = Array.from(wrapper.children);

  // переставляем карточки
  const reordered = customOrder.map(num => slides[num - 1]).filter(Boolean);

  wrapper.innerHTML = "";
  reordered.forEach(sl => wrapper.appendChild(sl));

  swiper.init();

  // ставим центральную карточку активной
  swiper.slideTo(3, 0); // индекс 3 = 4-я карточка (в центре)
});



const swiper = new Swiper(".doctorsSwiper", {
  slidesPerView: "auto",
  centeredSlides: true,
  loop: false,
  spaceBetween: 30,
  speed: 600,
  grabCursor: true,
  slideToClickedSlide: true,
  init: false, // ВАЖНО — отключаем автозапуск!
  on: {
    init(sw) {
      updateDepthEffect(sw);
    },
    slideChange(sw) {
      updateDepthEffect(sw);
    },
    click(sw, e) {
      const clicked = sw.clickedSlide;
      if (!clicked) return;
      const index = sw.slides.indexOf(clicked);

      if (clicked.classList.contains("active")) {
        const link = clicked.querySelector("a");
        if (link) {
          setTimeout(() => {
            window.location.href = link.getAttribute("href");
          }, 500);
        }
      } else {
        sw.slideTo(index);
      }
    },
  },
});


// функция визуального эффекта
function updateDepthEffect(swiper) {
  const activeIndex = swiper.activeIndex;

  swiper.slides.forEach((slide, i) => {
    const offset = i - activeIndex;
    const abs = Math.abs(offset);

    slide.classList.remove("active");

    // задаем масштаб и прозрачность по степени удалённости
    const scale = 1 - abs * 0.12; // центральная = 1, потом 0.88, 0.76 ...
    const opacity = 1 - abs * 0.15;
    const zIndex = 10 - abs;
    const translateX = offset * 1; // расстояние между слайдами

    slide.style.transform = `translateX(${translateX}px) scale(${scale})`;
    slide.style.opacity = opacity;
    slide.style.zIndex = zIndex;

    if (abs === 0) slide.classList.add("active");
  });
}

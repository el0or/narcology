const customOrder = [6, 4, 2, 1, 3, 5, 7,];

let swiper = null;
let isTransitioning = false;

window.addEventListener("DOMContentLoaded", () => {
  const wrapper = document.querySelector(".doctorsSwiper .swiper-wrapper");
  
  if (!wrapper) {
    return;
  }
  
  const slides = Array.from(wrapper.children);
  
  if (slides.length === 0) {
    return;
  }

  const reordered = [
    ...customOrder.map(n => slides[n - 1]).filter(Boolean),
    ...slides.filter((_, i) => !customOrder.includes(i + 1))
  ];
  const totalSlides = reordered.length;

  wrapper.innerHTML = "";
  
  const copies = 3;
  for (let i = 0; i < copies; i++) {
    reordered.forEach(sl => {
      const clone = sl.cloneNode(true);
      wrapper.appendChild(clone);
    });
  }

  if (!swiper) {
    swiper = new Swiper(".doctorsSwiper", {
      slidesPerView: "auto",
      centeredSlides: true,
      loop: false,
      spaceBetween: -120,
      speed: 600,
      grabCursor: true,
      slideToClickedSlide: true,
      on: {
        init(sw) {
          const startIndex = totalSlides;
          sw.slideTo(startIndex + 3, 0);
          updateDepthEffect(sw);
        },
        slideChange(sw) {
          updateDepthEffect(sw);
        },
        transitionEnd(sw) {
          if (isTransitioning) return;
          
          const currentIndex = sw.activeIndex;
          const minIndex = totalSlides;
          const maxIndex = totalSlides * 2 - 1;
          
          let targetIndex = null;
          
          if (currentIndex < minIndex) {
            targetIndex = currentIndex + totalSlides;
          } else if (currentIndex > maxIndex) {
            targetIndex = currentIndex - totalSlides;
          }
          
          if (targetIndex !== null) {
            isTransitioning = true;
            sw.allowSlidePrev = false;
            sw.allowSlideNext = false;
            sw.slideTo(targetIndex, 0);
            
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
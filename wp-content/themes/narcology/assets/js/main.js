(function () {
  const topbar = document.querySelector('.site-header .topbar');
  if (!topbar) return;

  let lastScrollTop = 0;

  function updateHeaderState() {
    // Только мобилка
    if (window.innerWidth >= 769) {
      topbar.classList.remove('fixed');
      return;
    }

    // Если меню открыто — фиксируем
    if (document.body.classList.contains('menu-open')) {
      topbar.classList.add('fixed');
      return;
    }

    const scrollTop = window.pageYOffset || document.documentElement.scrollTop;

    // Если наверху страницы — показываем
    if (scrollTop <= 0) {
      topbar.classList.add('fixed');
      lastScrollTop = 0;
      return;
    }

    // Скролл вверх — показываем
    if (scrollTop < lastScrollTop) {
      topbar.classList.add('fixed');
    }

    // Скролл вниз — убираем
    if (scrollTop > lastScrollTop && scrollTop > topbar.offsetHeight) {
      topbar.classList.remove('fixed');
    }

    lastScrollTop = scrollTop <= 0 ? 0 : scrollTop;
  }

  // Следим за скроллом
  window.addEventListener('scroll', updateHeaderState, { passive: true });

  // Вызовем сразу при загрузке, чтобы хедер был корректно отображён
  window.addEventListener('DOMContentLoaded', updateHeaderState);
  window.addEventListener('load', updateHeaderState);
})();


new Swiper('.certificatesSwiper', {
  navigation: {
    nextEl: '.certificates-swiper-button-next',
    prevEl: '.certificates-swiper-button-prev',
  },
  slidesPerView: 'auto',
  spaceBetween: 20,
  loop: true,
});

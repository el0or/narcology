window.addEventListener('DOMContentLoaded', () => {
  const container = document.querySelector('.sertificates');
  if (!container) return;

  // Берём все картинки из слайдов (в т.ч. дубликаты Swiper)
  const rawImages = Array.from(
    container.querySelectorAll('.block-sertificates-item img')
  );
  if (!rawImages.length) return;

  // Оставляем только уникальные по src
  const images = [];
  const seenSrc = new Set();

  rawImages.forEach((img) => {
    const src = img.currentSrc || img.src;
    if (!seenSrc.has(src)) {
      seenSrc.add(src);
      images.push(img);
    }
  });

  if (!images.length) return;

  let overlay = null;
  let bigImg = null;
  let thumbItems = [];
  let currentIndex = 0

  function showImage(index) {
    if (!bigImg) return;

    const total = images.length;
    currentIndex = (index + total) % total; // зацикливание

    const srcImg = images[currentIndex];
    bigImg.src = srcImg.currentSrc || srcImg.src;
    bigImg.alt = srcImg.alt || '';

    // активный thumbnail
    thumbItems.forEach((thumb, i) => {
      thumb.classList.toggle(
        'sertificates__lightbox-thumb--active',
        i === currentIndex
      );
    });
  }

  function closeLightbox() {
    if (overlay) {
      overlay.remove();
      overlay = null;
      bigImg = null;
      thumbItems = [];
    }
    document.removeEventListener('keydown', onKeyDown);
  }

  function onKeyDown(e) {
    if (e.key === 'Escape') {
      closeLightbox();
    } else if (e.key === 'ArrowRight') {
      showImage(currentIndex + 1);
    } else if (e.key === 'ArrowLeft') {
      showImage(currentIndex - 1);
    }
  }

  function openLightbox(startIndex) {
    closeLightbox(); // на всякий случай

    currentIndex = startIndex;

    overlay = document.createElement('div');
    overlay.className = 'sertificates__lightbox-overlay';

    const content = document.createElement('div');
    content.className = 'sertificates__lightbox-content';

    // большая картинка
    bigImg = document.createElement('img');
    bigImg.className = 'sertificates__lightbox-image';

    // крестик
    const closeBtn = document.createElement('button');
    closeBtn.type = 'button';
    closeBtn.className = 'sertificates__lightbox-close';
    closeBtn.innerHTML = '&times;';
    closeBtn.addEventListener('click', (e) => {
      e.stopPropagation();
      closeLightbox();
    });

    // кнопки навигации
    const prevBtn = document.createElement('button');
    prevBtn.type = 'button';
    prevBtn.className = 'sertificates__lightbox-nav sertificates__lightbox-nav--prev';
    prevBtn.innerHTML = '&#10094;';
    prevBtn.addEventListener('click', (e) => {
      e.stopPropagation();
      showImage(currentIndex - 1);
    });

    const nextBtn = document.createElement('button');
    nextBtn.type = 'button';
    nextBtn.className = 'sertificates__lightbox-nav sertificates__lightbox-nav--next';
    nextBtn.innerHTML = '&#10095;';
    nextBtn.addEventListener('click', (e) => {
      e.stopPropagation();
      showImage(currentIndex + 1);
    });

    // лента превью снизу
    const thumbsContainer = document.createElement('div');
    thumbsContainer.className = 'sertificates__lightbox-thumbs';
    thumbItems = [];

    images.forEach((imgEl, index) => {
      const thumb = document.createElement('img');
      thumb.className = 'sertificates__lightbox-thumb';
      thumb.src = imgEl.currentSrc || imgEl.src;
      thumb.alt = imgEl.alt || '';
      thumb.addEventListener('click', (e) => {
        e.stopPropagation();
        showImage(index);
      });
      thumbsContainer.appendChild(thumb);
      thumbItems.push(thumb);
    });

    // сборка DOM
    content.appendChild(closeBtn);
    content.appendChild(prevBtn);
    content.appendChild(nextBtn);
    content.appendChild(bigImg);
    content.appendChild(thumbsContainer);

    overlay.appendChild(content);
    document.body.appendChild(overlay);

    // клик по фону — закрытие
    overlay.addEventListener('click', () => {
      closeLightbox();
    });

    // клик внутри контента — не закрывать
    content.addEventListener('click', (e) => {
      e.stopPropagation();
    });

    document.addEventListener('keydown', onKeyDown);

    // показать стартовую картинку
    showImage(currentIndex);
  }

    function showImage(index) {
        if (!bigImg) return;

        const total = images.length;
        currentIndex = (index + total) % total;

        const srcImg = images[currentIndex];
        bigImg.src = srcImg.currentSrc || srcImg.src;
        bigImg.alt = srcImg.alt || '';

        thumbItems.forEach((thumb, i) => {
        thumb.classList.toggle(
            'sertificates__lightbox-thumb--active',
            i === currentIndex
        );
        });
    }


  // Открытие по клику на любую картинку
  container.addEventListener('click', (e) => {
    const img = e.target.closest('.block-sertificates-item img');
    if (!img) return;

    const src = img.currentSrc || img.src;

    // Ищем индекс по src среди уникальных
    const index = images.findIndex(
      (el) => (el.currentSrc || el.src) === src
    );
    if (index === -1) return;

    openLightbox(index);
  });
});

window.addEventListener('DOMContentLoaded', () => {
  // Ищем контейнер с фотографиями
  const photosContainer = document.querySelector('.photos');
  
  // Если контейнер не найден, выходим
  if (!photosContainer) return;

  // Собираем все картинки
  const rawImages = Array.from(
    photosContainer.querySelectorAll('.block-photos-item img')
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
  let currentIndex = 0;

  function showImage(index) {
    if (!bigImg) return;

    const total = images.length;
    currentIndex = (index + total) % total;

    const srcImg = images[currentIndex];
    bigImg.src = srcImg.currentSrc || srcImg.src;
    bigImg.alt = srcImg.alt || '';

    thumbItems.forEach((thumb, i) => {
      thumb.classList.toggle(
        'photos__lightbox-thumb--active',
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
    closeLightbox();
    currentIndex = startIndex;

    overlay = document.createElement('div');
    overlay.className = 'photos__lightbox-overlay';

    const content = document.createElement('div');
    content.className = 'photos__lightbox-content';

    bigImg = document.createElement('img');
    bigImg.className = 'photos__lightbox-image';

    const closeBtn = document.createElement('button');
    closeBtn.type = 'button';
    closeBtn.className = 'photos__lightbox-close';
    closeBtn.innerHTML = '&times;';
    closeBtn.addEventListener('click', (e) => {
      e.stopPropagation();
      closeLightbox();
    });

    const prevBtn = document.createElement('button');
    prevBtn.type = 'button';
    prevBtn.className = 'photos__lightbox-nav photos__lightbox-nav--prev';
    prevBtn.innerHTML = '&#10094;';
    prevBtn.addEventListener('click', (e) => {
      e.stopPropagation();
      showImage(currentIndex - 1);
    });

    const nextBtn = document.createElement('button');
    nextBtn.type = 'button';
    nextBtn.className = 'photos__lightbox-nav photos__lightbox-nav--next';
    nextBtn.innerHTML = '&#10095;';
    nextBtn.addEventListener('click', (e) => {
      e.stopPropagation();
      showImage(currentIndex + 1);
    });

    const thumbsContainer = document.createElement('div');
    thumbsContainer.className = 'photos__lightbox-thumbs';
    thumbItems = [];

    images.forEach((imgEl, index) => {
      const thumb = document.createElement('img');
      thumb.className = 'photos__lightbox-thumb';
      thumb.src = imgEl.currentSrc || imgEl.src;
      thumb.alt = imgEl.alt || '';
      thumb.addEventListener('click', (e) => {
        e.stopPropagation();
        showImage(index);
      });
      thumbsContainer.appendChild(thumb);
      thumbItems.push(thumb);
    });

    content.appendChild(closeBtn);
    content.appendChild(prevBtn);
    content.appendChild(nextBtn);
    content.appendChild(bigImg);
    content.appendChild(thumbsContainer);

    overlay.appendChild(content);
    document.body.appendChild(overlay);

    overlay.addEventListener('click', () => {
      closeLightbox();
    });

    content.addEventListener('click', (e) => {
      e.stopPropagation();
    });

    document.addEventListener('keydown', onKeyDown);
    showImage(currentIndex);
  }

  // Обработка кликов на изображения
  document.addEventListener('click', (e) => {
    const img = e.target.closest('.block-photos-item img');
    if (!img) return;

    const src = img.currentSrc || img.src;
    const index = images.findIndex(
      (el) => (el.currentSrc || el.src) === src
    );
    if (index === -1) return;

    openLightbox(index);
  });
});

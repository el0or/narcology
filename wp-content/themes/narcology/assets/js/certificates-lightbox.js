window.addEventListener('DOMContentLoaded', () => {
    const container = document.querySelector('.sertificates');
    if (!container) return;

    function closeLightbox() {
        const overlay = container.querySelector('.sertificates__lightbox-overlay');
        if (overlay) {
            overlay.remove();
        }
        document.removeEventListener('keydown', onKeyDown);
    }

    function onKeyDown(e) {
        if (e.key === 'Escape') {
            closeLightbox();
        }
    }

    container.addEventListener('click', (e) => {
        const img = e.target.closest('.block-sertificates-item img');
        if (!img) return;

        closeLightbox();

        const overlay = document.createElement('div');
        overlay.className = 'sertificates__lightbox-overlay';

        const bigImg = document.createElement('img');
        bigImg.className = 'sertificates__lightbox-image';
        
        bigImg.src = img.currentSrc || img.src;
        bigImg.alt = img.alt || '';

        overlay.appendChild(bigImg);
        container.appendChild(overlay);

        overlay.addEventListener('click', () => {
            closeLightbox();
        });

        document.addEventListener('keydown', onKeyDown);
    });
});



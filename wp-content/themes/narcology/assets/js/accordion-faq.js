document.addEventListener('DOMContentLoaded', function () {
    const faqItems = document.querySelectorAll('.faq__item');

    faqItems.forEach(item => {
        const header = item.querySelector('.faq__header');
        const body   = item.querySelector('.faq__body');

        header.addEventListener('click', () => {
            const isOpen = item.classList.contains('is-open');

            faqItems.forEach(i => {
                i.classList.remove('is-open');
                const b = i.querySelector('.faq__body');
                if (b) {
                    b.style.maxHeight = null;
                }
            });

            if (!isOpen) {
                item.classList.add('is-open');
                body.style.maxHeight = body.scrollHeight + 'px';
            } else {
                body.style.maxHeight = null;
            }
        });
    });
});

document.addEventListener('DOMContentLoaded', () => {
    const items = document.querySelectorAll('.faq__item');

    items.forEach(item => {
        const header = item.querySelector('.faq__header');

        header.addEventListener('click', () => {
            if (item.classList.contains('is-open')) return;

            items.forEach(i => i.classList.remove('is-open'));
            item.classList.add('is-open');
        });
    });
});

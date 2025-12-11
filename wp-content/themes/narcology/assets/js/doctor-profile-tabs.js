document.addEventListener('DOMContentLoaded', function () {
    const tabs = document.querySelectorAll('.doctor-profile__tab');
    const panels = document.querySelectorAll('.doctor-profile__tab-panel');

    if (tabs.length === 0 || panels.length === 0) {
        return;
    }

    tabs.forEach(function (tab) {
        tab.addEventListener('click', function () {
            const targetTab = this.getAttribute('data-tab');

            tabs.forEach(function (t) {
                t.classList.remove('doctor-profile__tab--active');
            });

            panels.forEach(function (panel) {
                panel.classList.remove('doctor-profile__tab-panel--active');
            });

            this.classList.add('doctor-profile__tab--active');

            const targetPanel = document.querySelector(
                '.doctor-profile__tab-panel[data-panel="' + targetTab + '"]'
            );
            if (targetPanel) {
                targetPanel.classList.add('doctor-profile__tab-panel--active');
            }
        });
    });
});

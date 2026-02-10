document.addEventListener('DOMContentLoaded', function () {
  const blocks = document.querySelectorAll('.doctor-profile');

  if (!blocks.length) return;

  blocks.forEach(function (block) {
    const tabs = block.querySelectorAll('.doctor-profile__tab');
    const panels = block.querySelectorAll('.doctor-profile__tab-panel');

    if (!tabs.length || !panels.length) return;

    tabs.forEach(function (tab) {
      tab.addEventListener('click', function (e) {
        e.preventDefault();

        const targetTab = this.getAttribute('data-tab');
        if (!targetTab) return;

        tabs.forEach(function (t) {
          t.classList.remove('doctor-profile__tab--active');
        });

        panels.forEach(function (p) {
          p.classList.remove('doctor-profile__tab-panel--active');
        });

        this.classList.add('doctor-profile__tab--active');

        const targetPanel = block.querySelector(
          '.doctor-profile__tab-panel[data-panel="' + targetTab + '"]'
        );

        if (targetPanel) {
          targetPanel.classList.add('doctor-profile__tab-panel--active');
        }
      });
    });
  });
});
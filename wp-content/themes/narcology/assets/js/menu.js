document.addEventListener('DOMContentLoaded', function () {
    const burgerMenu = document.querySelector('.burger-menu');
    const navSocial = document.querySelector('.nav-social');
    const menuOverlay = document.querySelector('.menu-overlay');
    const body = document.body;

    if (burgerMenu && navSocial) {
        function toggleMenu() {
            const isExpanded = burgerMenu.getAttribute('aria-expanded') === 'true';
            burgerMenu.setAttribute('aria-expanded', !isExpanded);
            navSocial.classList.toggle('active');
            burgerMenu.classList.toggle('active');

            if (menuOverlay) {
                menuOverlay.classList.toggle('active');
            }

            if (!isExpanded) {
                body.classList.add('menu-open');
            } else {
                body.classList.remove('menu-open');
            }
        }

        burgerMenu.addEventListener('click', function (e) {
            e.stopPropagation();
            toggleMenu();
        });

        if (menuOverlay) {
            menuOverlay.addEventListener('click', function () {
                if (navSocial.classList.contains('active')) {
                    toggleMenu();
                }
            });
        }
    }

    const menuToggles = document.querySelectorAll('.menu-toggle');
    const menuItemsWithChildren = document.querySelectorAll('.menu-item-has-children');

    function toggleSubmenu(toggle) {
        const isExpanded = toggle.getAttribute('aria-expanded') === 'true';
        const submenu = toggle.nextElementSibling;

        if (submenu && submenu.classList.contains('sub-menu')) {
            // Если подменю уже открыто и мы на мобилке - редирект
            if (isExpanded && window.innerWidth < 769) {
                window.location.href = '/catalog/';
                return;
            }

            const newExpandedState = !isExpanded;
            toggle.setAttribute('aria-expanded', newExpandedState);

            if (newExpandedState) {
                // Закрываем другие подменю
                menuToggles.forEach((otherToggle) => {
                    if (otherToggle !== toggle) {
                        const otherIsExpanded =
                            otherToggle.getAttribute('aria-expanded') === 'true';
                        if (otherIsExpanded) {
                            const otherSubmenu = otherToggle.nextElementSibling;
                            const otherMenuItem = otherToggle.closest('.menu-item-has-children');
                            if (otherSubmenu && otherSubmenu.classList.contains('sub-menu')) {
                                otherToggle.setAttribute('aria-expanded', 'false');
                                otherSubmenu.classList.remove('active');
                                otherToggle.classList.remove('active');
                                if (otherMenuItem) {
                                    otherMenuItem.classList.remove('submenu-open');
                                }
                                const otherItems = otherSubmenu.querySelectorAll('li');
                                otherItems.forEach((item) => item.classList.remove('animate-in'));
                            }
                        }
                    }
                });

                submenu.classList.add('active');
                toggle.classList.add('active');
                toggle.closest('.menu-item-has-children')?.classList.add('submenu-open');

                if (window.innerWidth < 769) {
                    const items = submenu.querySelectorAll('li');
                    items.forEach((item, index) => {
                        setTimeout(() => {
                            item.classList.add('animate-in');
                        }, index * 50);
                    });
                }
            } else {
                const items = submenu.querySelectorAll('li');
                items.forEach((item) => item.classList.remove('animate-in'));

                setTimeout(() => {
                    submenu.classList.remove('active');
                    toggle.classList.remove('active');
                    toggle.closest('.menu-item-has-children')?.classList.remove('submenu-open');
                }, 50);
            }
        }
    }


    menuToggles.forEach((toggle) => {
        const handleToggle = function (e) {
            if (window.innerWidth >= 769) {
                return;
            }
            e.preventDefault();
            e.stopPropagation();
            toggleSubmenu(toggle);
        };

        toggle.addEventListener('click', handleToggle);
        toggle.addEventListener('touchend', handleToggle);

        const menuLink = toggle.querySelector('.menu-link');
        const menuArrow = toggle.querySelector('.menu-arrow');

        if (menuLink) {
            const handleLink = function (e) {
                if (window.innerWidth >= 769) {
                    return;
                }
                e.preventDefault();
                e.stopPropagation();
                toggleSubmenu(toggle);
            };
            menuLink.addEventListener('click', handleLink);
            menuLink.addEventListener('touchend', handleLink);
        }

        if (menuArrow) {
            const handleArrow = function (e) {
                if (window.innerWidth >= 769) {
                    return;
                }
                e.preventDefault();
                e.stopPropagation();
                toggleSubmenu(toggle);
            };
            menuArrow.addEventListener('click', handleArrow);
            menuArrow.addEventListener('touchend', handleArrow);
        }
    });

    menuItemsWithChildren.forEach((menuItem) => {
        let link = null;
        for (let child of menuItem.children) {
            if (child.tagName === 'A' || child.classList.contains('menu-toggle')) {
                link = child;
                break;
            }
        }

        let submenu = null;
        for (let child of menuItem.children) {
            if (child.classList.contains('sub-menu')) {
                submenu = child;
                break;
            }
        }

        if (link && submenu && window.innerWidth >= 769) {
            let touchStartTime = 0;

            link.addEventListener(
                'touchstart',
                function (e) {
                    touchStartTime = Date.now();
                },
                { passive: true }
            );

            link.addEventListener('touchend', function (e) {
                const touchDuration = Date.now() - touchStartTime;
                if (touchDuration < 300) {
                    e.preventDefault();
                    e.stopPropagation();

                    const isOpen = menuItem.classList.contains('submenu-open');

                    if (isOpen) {
                        menuItem.classList.remove('submenu-open');
                        submenu.classList.remove('active');
                    } else {
                        menuItemsWithChildren.forEach((item) => {
                            if (item !== menuItem) {
                                item.classList.remove('submenu-open');
                                const itemSubmenu = Array.from(item.children).find((child) =>
                                    child.classList.contains('sub-menu')
                                );
                                if (itemSubmenu) {
                                    itemSubmenu.classList.remove('active');
                                }
                            }
                        });

                        menuItem.classList.add('submenu-open');
                        submenu.classList.add('active');
                    }
                }
            });
        }
    });

    document.querySelectorAll('.menu-toggle, .menu-item-has-children > a, .menu-arrow').forEach(toggle => {
        toggle.onclick = function(e) {
            e.preventDefault();
            window.location.href = '/catalog/';
        };
    });

    document.addEventListener('click', function (e) {
        if (window.innerWidth < 769) {
            if (!e.target.closest('.menu-item-has-children')) {
                menuToggles.forEach((toggle) => {
                    const isExpanded = toggle.getAttribute('aria-expanded') === 'true';
                    if (isExpanded) {
                        const submenu = toggle.nextElementSibling;
                        const menuItem = toggle.closest('.menu-item-has-children');
                        if (submenu && submenu.classList.contains('sub-menu')) {
                            toggle.setAttribute('aria-expanded', 'false');
                            const items = submenu.querySelectorAll('li');
                            items.forEach((item) => item.classList.remove('animate-in'));

                            setTimeout(() => {
                                submenu.classList.remove('active');
                                toggle.classList.remove('active');
                                if (menuItem) {
                                    menuItem.classList.remove('submenu-open');
                                }
                            }, 50);
                        }
                    }
                });
            }
        } else {
            const clickedMenuItem = e.target.closest('.menu-item-has-children');
            const clickedSubmenu = e.target.closest('.sub-menu');

            if (!clickedMenuItem && !clickedSubmenu) {
                menuItemsWithChildren.forEach((menuItem) => {
                    if (menuItem.classList.contains('submenu-open')) {
                        menuItem.classList.remove('submenu-open');
                        const submenu = Array.from(menuItem.children).find((child) =>
                            child.classList.contains('sub-menu')
                        );
                        if (submenu) {
                            submenu.classList.remove('active');
                        }
                    }
                });
            }
        }
    });
});

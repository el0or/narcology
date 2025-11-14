
<!doctype html>
<html <?php language_attributes(); ?>>
<head>
  <meta charset="<?php bloginfo('charset'); ?>" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <?php wp_head(); ?>
</head>
<body <?php body_class(); ?>>
<header class="site-header">
  <div class="container">
    <div class="topbar">
      <p>Адрес клиники</p>

      <button class="burger-menu" aria-label="Открыть меню" aria-expanded="false">
        <span></span>
        <span></span>
        <span></span>
      </button>

      <div class="menu-overlay"></div>

      <div class="nav-social">
          <nav class="navbar">
              <?php
              wp_nav_menu([
                  'theme_location' => 'header_menu',
                  'container'      => false,
                  'items_wrap'     => '%3$s',
                  'fallback_cb'    => false,
                  'walker'         => new Only_Links_Walker(),
              ]);
              ?>
          </nav>

          <div class="socials">
            <img src="\wp-content\themes\narcology\assets\images\header_icons\Rectangle 12.svg" alt="">
            <img src="\wp-content\themes\narcology\assets\images\header_icons\Rectangle 13.svg" alt="">
          </div>
      </div>
    </div>

    <div class="middlebar">
      <div class="brand">
          <div class="logo">Логотип</div>
        </div>

        <div class="contact">
          <div class="phone">+7 000-000-00-00</div>
          <div class="subnote">Анонимно 24/7</div>
        </div>

        <div class="cta-search">
          <button class="btn">Заказать звонок</button>
          <label class="search">
            <svg class="search-icon" viewBox="0 0 24 24" aria-hidden="true">
              <path fill="#6b7280" d="M10 2a8 8 0 105.293 14.293l4.707 4.707 1.414-1.414-4.707-4.707A8 8 0 0010 2zm0 2a6 6 0 110 12A6 6 0 0110 4z"/>
            </svg>
            <input type="search" placeholder="Поиск" aria-label="Поиск по сайту">
          </label>
        </div>
    </div>

    <nav class="mainnav" aria-label="Основная навигация">
        <?php
        wp_nav_menu([
            'theme_location' => 'middle_menu',
            'container'      => false,
            'items_wrap'     => '%3$s',
            'fallback_cb'    => false,
            'walker'         => new Only_Links_Walker(),
        ]);
        ?>
    </nav>
  </div>
</header>
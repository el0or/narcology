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
      </div>
      <div class="adress-img">
        <img src="\wp-content\themes\narcology\assets\images\header_icons\mark.svg" alt="">
        <p>Донецк в ДНР, ул. 50-летия СССР, 157А</p>
      </div>
    </div>

    <div class="middlebar">
      <div class="brand">
          <div class="logo">Логотип</div>
      </div>

      <label class="search">
        <svg class="search-icon" viewBox="0 0 24 24" aria-hidden="true">
          <path fill="#6b7280" d="M10 2a8 8 0 105.293 14.293l4.707 4.707 1.414-1.414-4.707-4.707A8 8 0 0010 2zm0 2a6 6 0 110 12A6 6 0 0110 4z"/>
        </svg>
        <input type="search" class="live-search" placeholder="Поиск по сайту" aria-label="Поиск по сайту">
        <ul class="search-suggestions"></ul>
      </label>

      <div class="contact">
        <div class="phone-img">
          <img src="\wp-content\themes\narcology\assets\images\header_icons\phone.svg" alt="">
          <div class="phone">+7 000-000-00-00</div>
        </div>
        <div class="subnote">Анонимно 24/7</div>
      </div>

      <button class="btn">Заказать звонок</button>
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
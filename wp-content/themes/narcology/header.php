<?php
$contacts = my_get_contacts();
?>
<!doctype html>
<html <?php language_attributes(); ?>>
<head>
  <meta charset="<?php bloginfo('charset'); ?>" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link rel="manifest" href="/wp-content/themes/narcology/assets/favicon/manifest.json">
  <link rel="shortcut icon" href="/wp-content/themes/narcology/assets/favicon/favicon.ico" type="image/x-icon" />
  <link rel="icon" type="image/png" sizes="96x96" href="/wp-content/themes/narcology/assets/favicon/favicon-96x96.png" />
  <link rel="icon" type="image/png" sizes="192x192" href="/wp-content/themes/narcology/assets/favicon/favicon-192x192.png" />
  <link rel="icon" type="image/png" sizes="512x512" href="/wp-content/themes/narcology/assets/favicon/favicon-512x512.png" />
  <link rel="apple-touch-icon" sizes="180x180" href="/wp-content/themes/narcology/assets/favicon/apple-touch-icon.png" />
  <?php wp_head(); ?>
</head>
<body <?php body_class(); ?>>
<header class="site-header">
  <div class="container">
    <div class="topbar-container">
      <div class="topbar">
        <?php if ( is_front_page() ) : ?>
          <div class="mobile-logo">
            <div class="logo">Наркология</div>
          </div>
        <?php else : ?>
          <a class="mobile-logo" href="<?php echo esc_url( home_url('/') ); ?>" rel="home">
            <div class="logo">Наркология</div>
          </a>
        <?php endif; ?>

        <button class="burger-menu" aria-label="Открыть меню" aria-expanded="false">
          <span></span>
          <span></span>
          <span></span>
        </button>

        <div class="menu-overlay"></div>

        <a href="tel:<?php echo esc_attr( $contacts['phone1_href'] ); ?>" class="mobile-phone-icon" aria-label="Позвонить">
          <svg width="50" height="50" viewBox="0 0 50 50" fill="none" xmlns="http://www.w3.org/2000/svg">
            <rect width="50" height="50" rx="25" fill="#5B4CD8"/>
            <path d="M22.5025 17.2572C22.1987 16.4979 21.4633 16 20.6455 16H17.8947C16.8483 16 16 16.8481 16 17.8945C16 26.7892 23.2108 34 32.1055 34C33.1519 34 34 33.1516 34 32.1052L34.0005 29.354C34.0005 28.5361 33.5027 27.8009 32.7434 27.4971L30.1069 26.4429C29.4249 26.1701 28.6483 26.2929 28.0839 26.7632L27.4035 27.3307C26.6089 27.9929 25.4396 27.9402 24.7082 27.2088L22.7922 25.2911C22.0608 24.5596 22.0067 23.3913 22.6689 22.5967L23.2363 21.9163C23.7066 21.352 23.8305 20.5752 23.5577 19.8931L22.5025 17.2572Z" fill="white"/>
          </svg>
        </a>

        <div class="nav-social">
            <nav class="navbar">
                <form class="search" role="search" method="get" action="<?php echo home_url( '/' ); ?>">
                    <svg class="search-icon" viewBox="0 0 24 24" aria-hidden="true" role="button">
                      <path fill="#6b7280" d="M10 2a8 8 0 105.293 14.293l4.707 4.707 1.414-1.414-4.707-4.707A8 8 0 0010 2zm0 2a6 6 0 110 12A6 6 0 0110 4z"></path>
                    </svg>
                    <input type="search"
                          class="live-search"
                          name="s"
                          placeholder="Поиск..."
                          autocomplete="off">
                    <ul class="search-suggestions"></ul>
                </form>
                <?php wp_nav_menu([
                    'theme_location' => 'header_menu',
                    'container' => false,
                    'items_wrap' => '<ul>%3$s</ul>',
                    'fallback_cb' => false,
                    'walker' => new Mobile_Menu_Walker(),
                ]); ?>
            </nav>
            <div class="nav-mobile-extra">
              <div class="contact">
                <div class="phone-img">
                  <img src="\wp-content\themes\narcology\assets\images\header_icons\phone.svg" alt="">
                  <div class="phone" href="<?php echo esc_url( $contacts['phone1_href'] ); ?>">
                      <?php echo esc_html( $contacts['phone1'] ); ?>
                  </div>
                </div>
                <div class="subnote">Анонимно 24/7</div>
              </div>
              <?php if ( !empty($contacts['map']) && $contacts['map'] !== '#' ): ?>
                <a href="<?php echo esc_url( $contacts['map'] ); ?>" 
                  class="adress-img" 
                  target="_blank" 
                  rel="noopener noreferrer"
                  aria-label="Открыть адрес на карте">
              <?php else: ?>
                <div class="adress-img">
              <?php endif; ?>
              
                  <img src="\wp-content\themes\narcology\assets\images\header_icons\mark.svg" alt="">
                  <p><?php echo esc_html( $contacts['address'] ); ?></p>
                  
              <?php if ( !empty($contacts['map']) && $contacts['map'] !== '#' ): ?>
                </a>
              <?php else: ?>
                </div>
              <?php endif; ?>
              <button class="btn" id="wow-modal-id-1">Заказать звонок</button>
            </div>
        </div>

        <?php if ( !empty($contacts['map']) && $contacts['map'] !== '#' ): ?>
          <a href="<?php echo esc_url( $contacts['map'] ); ?>" 
            class="adress-img" 
            target="_blank" 
            rel="noopener noreferrer"
            aria-label="Открыть адрес на карте">
        <?php else: ?>
          <div class="adress-img">
        <?php endif; ?>
        
            <img src="\wp-content\themes\narcology\assets\images\header_icons\mark.svg" alt="">
            <p><?php echo esc_html( $contacts['address'] ); ?></p>
            
        <?php if ( !empty($contacts['map']) && $contacts['map'] !== '#' ): ?>
          </a>
        <?php else: ?>
          </div>
        <?php endif; ?>
      </div>
    </div>

    <div class="middlebar">
      <?php if ( is_front_page() ) : ?>
        <div class="mobile-logo">
          <div class="logo">Наркология</div>
        </div>
      <?php else : ?>
        <a class="mobile-logo" href="<?php echo esc_url( home_url('/') ); ?>" rel="home">
          <div class="logo">Наркология</div>
        </a>
      <?php endif; ?>

      <form class="search" role="search" method="get" action="<?php echo home_url( '/' ); ?>">
          <svg class="search-icon" viewBox="0 0 24 24" aria-hidden="true" role="button">
            <path fill="#6b7280" d="M10 2a8 8 0 105.293 14.293l4.707 4.707 1.414-1.414-4.707-4.707A8 8 0 0010 2zm0 2a6 6 0 110 12A6 6 0 0110 4z"></path>
          </svg>
          <input type="search"
                class="live-search"
                name="s"
                placeholder="Поиск..."
                autocomplete="off">
          <ul class="search-suggestions"></ul>
      </form>

      <div class="contact">
        <div class="phone-img">
          <img src="\wp-content\themes\narcology\assets\images\header_icons\phone.svg" alt="">
          <a href="tel:<?php echo esc_attr( $contacts['phone1_href'] ); ?>" class="phone">
            <?php echo esc_html( $contacts['phone1'] ); ?>
          </a>
        </div>
        <div class="subnote">Анонимно 24/7</div>
      </div>

      <button class="btn" id="wow-modal-id-1">Заказать звонок</button>
    </div>

    <nav class="mainnav" aria-label="Основная навигация">
        <?php wp_nav_menu([
            'theme_location' => 'middle_menu',
            'container' => false,
            'items_wrap' => '%3$s',
            'fallback_cb' => false,
            'walker' => new Only_Links_Walker(),
        ]); ?>
    </nav>
  </div>
</header>
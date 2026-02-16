<?php
$contacts = my_get_contacts();
?>
<footer class="site-footer">
    <div class="footer-main">
      <div class="footer-container">
        <div class="footer-grid">
          <div class="footer-col footer-company">
          <div class="footer-placeholder-block"></div>

            <span class="footer-title-large">Действуют мобильные медицинские бригады</span>
            <div class="footer-details">
              <p class="footer-description">Официальный сайт наркологической клиники первой помощи при алкоголизме и наркомании</p>
              <p><b>ИП:</b> Писарев Сергей Юрьевич</p>
              <p><b>ИНН:</b> 616403206199</p>
              <p><b>ОГРНИП:</b> 325619600178157</p>
              <p><b>Юридический адрес:</b> г. Ростов-на-Дону, ул. 26-я Линия, д. 35/2, кв. 82</p>
              <p><b>Телефон:</b> 8 (928) 613-11-83</p>
            </div>
          </div>

          <div class="footer-col footer-contacts">
            <span class="footer-title">КОНТАКТЫ</span>
            <p class="footer-availability">Ежедневно, круглосуточно</p>
            <div class="footer-phone-list">
              <a href="tel:<?php echo esc_attr( $contacts['phone1_href'] ); ?>" class="footer-phone">
                <svg class="footer-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                  <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"/>
                </svg>
                <span><?php echo esc_html( $contacts['phone1'] ); ?></span>
              </a>
            <?php if ( ! empty( $contacts['phone2'] ) ) : ?>
              <a href="tel:<?php echo esc_attr( $contacts['phone2_href'] ); ?>" class="footer-phone">
                <svg class="footer-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                  <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"/>
                </svg>
                <span><?php echo esc_html( $contacts['phone2'] ); ?></span>
              </a>
            <?php endif; ?>
            </div>

            <div class="footer-contact-item">
              <?php if ( !empty($contacts['map']) && $contacts['map'] !== '#' ): ?>
                <a href="<?php echo esc_url( $contacts['map'] ); ?>" 
                  class="footer-contact-item-address" 
                  target="_blank" 
                  rel="noopener noreferrer"
                  aria-label="Открыть адрес на карте">
              <?php else: ?>
                <div class="footer-contact-item-address">
              <?php endif; ?>
              
                  <svg class="footer-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/>
                    <circle cx="12" cy="10" r="3"/>
                  </svg>
                  <span><?php echo esc_html( $contacts['address'] ); ?></span>
                  
              <?php if ( !empty($contacts['map']) && $contacts['map'] !== '#' ): ?>
                </a>
              <?php else: ?>
                </div>
              <?php endif; ?>
            </div>

            <?php if ( ! empty( $contacts['email'] ) ) : ?>      
            <div class="footer-contact-item">            
              <div class="footer-contact-item-email">
                <svg class="footer-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                  <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/>
                  <polyline points="22,6 12,13 2,6"/>
                </svg>
                <a href="mailto:<?php echo esc_attr( $contacts['email'] ); ?>">
                    <?php echo esc_html( $contacts['email'] ); ?>
                </a>
              </div>
              <span>Электронная почта</span>
            </div>
            <?php endif; ?>
            
            <?php if (( ! empty( $contacts['vk'] ) ) or ( ! empty( $contacts['telegram'] ) )) : ?>
            <div class="footer-social">              
              <span class="footer-title">СОЦИАЛЬНЫЕ СЕТИ</span>
              <div class="footer-social-icons">
            <?php if ( ! empty( $contacts['vk'] ) ) : ?>
                <a href="<?php echo esc_url( $contacts['vk'] ); ?>" class="footer-social-icon" aria-label="VK">
                  <img src="\wp-content\themes\narcology\assets\images\header_icons\vk.svg" alt="">
                </a>
            <?php endif; ?>
            <?php if ( ! empty( $contacts['telegram'] ) ) : ?>
                <a href="tel:<?php echo esc_attr( $contacts['telegram'] ); ?>" class="footer-social-icon" aria-label="Telegram">
                  <img src="\wp-content\themes\narcology\assets\images\header_icons\tg.svg" alt="">
                </a>
            <?php endif; ?>
              </div>
            </div>
            <?php endif; ?>
          </div>

          <div class="footer-col footer-links">
            <span class="footer-title">ПОЛЕЗНЫЕ ССЫЛКИ</span>
            <ul class="footer-link-list">
              <?php
                wp_nav_menu([
                  'theme_location' => 'footer_menu',
                  'container'      => false,
                  'items_wrap'     => '%3$s',
                  'fallback_cb'    => false,
                  'walker'         => new Only_Links_Walker(),
                ]);
              ?>
            </ul>
          </div>

          <div class="footer-col footer-right">
            <div class="footer-search">
              <form class="search" role="search" method="get" action="<?php echo home_url( '/' ); ?>">
                  <svg class="footer-search-icon" viewBox="0 0 24 24" aria-hidden="true" role="button">
                    <path fill="#6b7280" d="M10 2a8 8 0 105.293 14.293l4.707 4.707 1.414-1.414-4.707-4.707A8 8 0 0010 2zm0 2a6 6 0 110 12A6 6 0 0110 4z"></path>
                  </svg>
                  <input type="search"
                        class="live-search"
                        name="s"
                        placeholder="Поиск..."
                        autocomplete="off">
                  <ul class="search-suggestions"></ul>
              </form>
            </div>

            <div class="footer-payment">
              <span class="footer-payment-title">ОНЛАЙН ОПЛАТА УСЛУГ</span>
              <div class="footer-payment-logos">
                <div class="footer-payment-logo">MasterCard</div>
                <div class="footer-payment-logo">Visa</div>
                <div class="footer-payment-logo">Мир</div>
              </div>
              <div class="footer-payment-cash">НАЛИЧНЫМИ</div>
            </div>

            <!-- <div class="footer-rating">
              <div class="footer-rating-value-stars">
                <div class="footer-rating-img">
                  <img src="\wp-content\themes\narcology\assets\images\header_icons\mapDot.svg" alt="">
                </div>
                <div class="footer-rating-value">4,3</div>
                  <div class="footer-rating-stars">
                    <svg viewBox="0 0 24 24" fill="#fbbf24"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
                    <svg viewBox="0 0 24 24" fill="#fbbf24"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
                    <svg viewBox="0 0 24 24" fill="#fbbf24"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
                    <svg viewBox="0 0 24 24" fill="#fbbf24"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
                    <div class="footer-star-partial-wrapper">
                      <svg class="footer-star-bg" viewBox="0 0 24 24" fill="#e5e7eb"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
                      <svg class="footer-star-fill" viewBox="0 0 24 24" fill="#fbbf24"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
                    </div>
                  </div>
              </div>
              <div class="footer-rating-text">Рейтинг организации в Яндексе</div>
            </div> -->

            <!-- <div class="footer-accessibility">
              <svg class="footer-accessibility-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                <circle cx="12" cy="12" r="3"/>
              </svg>
            </div> -->
          </div>
        </div>

        <div class="footer-services">
          <span class="footer-title">ОСНОВНЫЕ УСЛУГИ</span>
          <ul class="footer-services-list">
            <?php
                wp_nav_menu([
                  'theme_location' => 'footer_low_menu',
                  'container'      => false,
                  'items_wrap'     => '%3$s',
                  'fallback_cb'    => false,
                  'walker'         => new Only_Links_Walker(),
                ]);
              ?>
          </ul>
        </div>
      </div>
    </div>

    <div class="footer-bottom">
      <div class="footer-container">
        <p class="footer-disclaimer">
          Имеются противопоказания, необходимо проконсультироваться со специалистом. <span class="age-badge">18+</span>
        </p>
        <p class="footer-partner">
          Стационарные услуги оказываются клиникой-партнером ООО "Югэкосервис+", ИНН 616403206199, Лицензия № ЛО-61-01-006834 от 20.08.2019 г., адрес: 344037, РОССИЯ, РОСТОВСКАЯ ОБЛ, Г. РОСТОВ-НА-ДОНУ, УЛ 26-Я ЛИНИЯ, Д 35/2, КВ 82
        </p>
        <p class="footer-legal">
          Сайт носит исключительно информационный характер и не является публичной офертой, определяемой положениями ч. 2 ст. 437 ГК РФ. Информация, размещенная на сайте, не должна использоваться в качестве медицинских рекомендаций. Постановка диагноза является прерогативой лечащего врача. Все права принадлежат ИП Писарев Сергей Юрьевич. Реклама не размещается. Сайт использует файлы cookie. <span class="footer-copyright">©2019-2026</span>
        </p>
      </div>
    </div>
  </footer>

  <div id="cookie-popup" class="cookie-popup">
    <div class="cookie-text">
      Для улучшения работы сайта мы используем файлы cookie. Вы всегда можете отключить файлы cookie в настройках браузера.
    </div>
    <button id="cookie-accept" class="cookie-btn">Хорошо</button>
  </div>

  <script>
  document.addEventListener("DOMContentLoaded", function () {
    const cookiePopup = document.getElementById('cookie-popup');
    const cookieAccept = document.getElementById('cookie-accept');

    if (localStorage.getItem('cookieAccepted') === 'true') {
      cookiePopup.style.display = 'none';
    }

    cookieAccept.addEventListener('click', function () {
      cookiePopup.style.display = 'none';
      localStorage.setItem('cookieAccepted', 'true');
    });
  });
</script>
<?php wp_footer(); ?>
</body>
</html>

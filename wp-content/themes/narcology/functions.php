<?php
if (!defined('ABSPATH')) {
    exit();
}

if (!defined('NARCOLOGY_VERSION')) {
    define('NARCOLOGY_VERSION', wp_get_theme()->get('Version'));
}

add_action('after_setup_theme', function () {
    add_theme_support('title-tag');
    add_theme_support('post-thumbnails');
    add_theme_support('html5', [
        'search-form',
        'gallery',
        'caption',
        'comment-list',
        'comment-form',
    ]);
    register_nav_menus([
        'primary' => __('Primary Menu', 'narcology'),
    ]);
});

add_action('wp_enqueue_scripts', function () {
    $dist_css = get_stylesheet_directory() . '/assets/css/main.css';
    $dist_js = get_stylesheet_directory_uri() . '/assets/js/main.js';

    $css_ver = file_exists($dist_css) ? filemtime($dist_css) : NARCOLOGY_VERSION;
    wp_enqueue_style(
        'narcology-styles',
        get_stylesheet_directory_uri() . '/assets/css/main.css',
        [],
        $css_ver,
    );

    wp_enqueue_script('narcology-main', $dist_js, [], NARCOLOGY_VERSION, true);
    wp_enqueue_script(
        'narcology-menu',
        get_stylesheet_directory_uri() . '/assets/js/menu.js',
        [],
        NARCOLOGY_VERSION,
        true,
    );

    // Подключаем слайдер main-doctor
    wp_enqueue_script(
        'main-doctor-slider',
        get_stylesheet_directory_uri() . '/assets/js/main-doctor-slider.js',
        ['narcology-main'], // зависимость от main.js (если там Swiper)
        NARCOLOGY_VERSION,
        true
    );

    // Подключаем лайтбокс для блока photos
    wp_enqueue_script(
        'photos-lightbox',
        get_stylesheet_directory_uri() . '/assets/js/photos-lightbox.js',
        ['narcology-main'],
        NARCOLOGY_VERSION,
        true
    );

    // Подключаем js файл для профиля врача
    wp_enqueue_script(
        'doctor-profile-documents',
        get_stylesheet_directory_uri() . '/assets/js/doctor-profile-documents.js',
        ['narcology-main'],
        NARCOLOGY_VERSION,
        true
    );

    wp_enqueue_script(
        'phone-mask',
        get_template_directory_uri() . '/assets/js/phone-mask.js',
        ['narcology-main'],
        NARCOLOGY_VERSION,
        true
    );
    
    wp_enqueue_script(
        'block-form',
        get_template_directory_uri() . '/assets/js/block-form.js',
        ['narcology-main'],
        NARCOLOGY_VERSION,
        true
    );  
    
    wp_enqueue_script(
        'accordion-faq',
        get_template_directory_uri() . '/assets/js/accordion-faq.js',
        ['narcology-main'],
        NARCOLOGY_VERSION,
        true
    );
});


require_once get_template_directory() . '/inc/shortcodes.php';

//Header nav

class Only_Links_Walker extends Walker_Nav_Menu
{
    function start_el(&$output, $item, $depth = 0, $args = null, $id = 0)
    {
        $url = !empty($item->url) ? esc_attr($item->url) : '#';
        $title = esc_html($item->title);
        $output .= "<a href=\"{$url}\">{$title}</a>";
    }
}

class Mobile_Menu_Walker extends Walker_Nav_Menu
{
    function start_lvl(&$output, $depth = 0, $args = null)
    {
        $indent = str_repeat("\t", $depth);
        $output .= "\n$indent<ul class=\"sub-menu\">\n";
    }

    function end_lvl(&$output, $depth = 0, $args = null)
    {
        $indent = str_repeat("\t", $depth);
        $output .= "$indent</ul>\n";
    }

    function start_el(&$output, $item, $depth = 0, $args = null, $id = 0)
    {
        $indent = $depth ? str_repeat("\t", $depth) : '';

        $classes = empty($item->classes) ? [] : (array) $item->classes;
        $classes[] = 'menu-item-' . $item->ID;

        $has_children = in_array('menu-item-has-children', $classes);

        $output .= $indent . '<li class="' . implode(' ', $classes) . '">';

        $url = !empty($item->url) ? esc_attr($item->url) : '#';
        $title = esc_html($item->title);

        if ($has_children && $depth === 0) {
            $output .=
                '<button class="menu-toggle" aria-expanded="false" aria-label="Открыть подменю">';
            $output .= '<span class="menu-link">' . $title . '</span>';
            $output .= '<span class="menu-arrow"></span>';
            $output .= '</button>';
        } else {
            $output .= '<a href="' . $url . '">' . $title . '</a>';
        }
    }

    function end_el(&$output, $item, $depth = 0, $args = null)
    {
        $output .= "</li>\n";
    }
}

function theme_register_menus()
{
    register_nav_menus([
        'header_menu' => 'top-menu',
        'middle_menu' => 'middle-menu',
        'footer_menu' => 'footer-menu',
        'footer_low_menu' => 'footer-low-menu',
    ]);
}
add_action('init', 'theme_register_menus');

function enqueue_swiper_assets()
{
    wp_enqueue_style(
        'swiper-css',
        get_template_directory_uri() . '/assets/vendor/swiper/swiper-bundle.min.css',
        [],
        filemtime(get_template_directory() . '/assets/vendor/swiper/swiper-bundle.min.css'),
    );

    wp_enqueue_script(
        'swiper-js',
        get_template_directory_uri() . '/assets/vendor/swiper/swiper-bundle.min.js',
        [],
        filemtime(get_template_directory() . '/assets/vendor/swiper/swiper-bundle.min.js'),
        true,
    );

    wp_enqueue_script(
        'doctors-slider',
        get_template_directory_uri() . '/assets/js/doctors-slider.js',
        ['swiper-js'],
        null,
        true,
    );

    wp_enqueue_script(
        'articles-slider',
        get_template_directory_uri() . '/assets/js/articles-slider.js',
        ['swiper-js'],
        null,
        true,
    );

    wp_enqueue_script(
        'steps-slider',
        get_template_directory_uri() . '/assets/js/steps-slider.js',
        ['swiper-js'],
        null,
        true,
    );

    wp_enqueue_script(
        'certificates-slider',
        get_template_directory_uri() . '/assets/js/certificates-slider.js',
        ['swiper-js'],
        null,
        true,
    );

    wp_enqueue_script(
        'doctor-profile-tabs',
        get_template_directory_uri() . '/assets/js/doctor-profile-tabs.js',
        [],
        filemtime(get_template_directory() . '/assets/js/doctor-profile-tabs.js'),
        true,
    );

    wp_enqueue_script(
        'doctor-profile-reviews',
        get_template_directory_uri() . '/assets/js/doctor-profile-reviews.js',
        ['swiper-js'],
        filemtime(get_template_directory() . '/assets/js/doctor-profile-reviews.js'),
        true,
    );

    wp_enqueue_script(
        'certificates-lightbox',
        get_template_directory_uri() . '/assets/js/certificates-lightbox.js',
        [],
        null,
        true,
    );
}
add_action('wp_enqueue_scripts', 'enqueue_swiper_assets');

// поиск меню Ajax search suggestions
add_action('wp_ajax_search_suggestions', 'search_suggestions');
add_action('wp_ajax_nopriv_search_suggestions', 'search_suggestions');

function search_suggestions()
{
    $query = sanitize_text_field($_GET['q']);

    $args = [
        's' => $query,
        'posts_per_page' => 5,
        'post_type' => ['post', 'page'], // можно добавить свои CPT
    ];

    $posts = get_posts($args);

    $suggestions = [];

    foreach ($posts as $post) {
        $suggestions[] = [
            'title' => $post->post_title,
            'link' => get_permalink($post),
        ];
    }

    wp_send_json($suggestions);
}
function custom_search_script()
{
    ?>
  <script>
    document.addEventListener('DOMContentLoaded', () => {
      const searchBlocks = document.querySelectorAll('.search');

      searchBlocks.forEach(block => {
        const input = block.querySelector('.live-search');
        const box = block.querySelector('.search-suggestions');
        const searchIcon = block.querySelector('.search-icon');

        // Обработчик клика на иконку поиска
        searchIcon.addEventListener('click', function() {
          const searchValue = input.value.trim();
          if (searchValue.length > 0) {
            window.location.href = '<?php echo home_url('/'); ?>?s=' + encodeURIComponent(searchValue);
          }
        });

        // Живой поиск (автодополнение)
        input.addEventListener('input', function () {
          let q = this.value.trim();

          if (q.length < 2) {
            box.innerHTML = "";
            box.style.display = "none";
            return;
          }

          fetch(`/wp-admin/admin-ajax.php?action=search_suggestions&q=${encodeURIComponent(q)}`)
            .then(res => res.json())
            .then(data => {
              box.innerHTML = "";
              if (data.length === 0) {
                box.style.display = "none";
                return;
              }

              data.forEach(item => {
                let li = document.createElement('li');
                li.innerHTML = item.title;
                li.addEventListener('click', () => location.href = item.link);
                box.appendChild(li);
              });

              box.style.display = "block";
            });
        });

        // Закрытие подсказок при клике вне формы
        document.addEventListener('click', (e) => {
          if (!e.target.closest('.search')) {
            box.style.display = "none";
          }
        });
      });
    });
  </script>
  <?php
}
add_action('wp_footer', 'custom_search_script');


function custom_breadcrumbs()
{
    // Settings
    $separator = ' / ';
    $home_title = 'Главная';

    global $post;

    echo '<nav class="breadcrumbs">';

    echo '<a href="' . home_url() . '">' . $home_title . '</a>';

    if (!is_front_page()) {
        echo $separator;

        if (is_page()) {
            if ($post->post_parent) {
                $parents = array_reverse(get_post_ancestors($post->ID));
                foreach ($parents as $parent_id) {
                    echo '<a href="' .
                        get_permalink($parent_id) .
                        '">' .
                        get_the_title($parent_id) .
                        '</a>' .
                        $separator;
                }
            }

            echo '<span>' . get_the_title() . '</span>';
        } elseif (is_single()) {
            $category = get_the_category();
            if (!empty($category)) {
                echo '<a href="' .
                    get_category_link($category[0]->term_id) .
                    '">' .
                    $category[0]->name .
                    '</a>' .
                    $separator;
            }
            echo '<span>' . get_the_title() . '</span>';
        } elseif (is_category()) {
            echo '<span>' . single_cat_title('', false) . '</span>';
        }
    }

    echo '</nav>';
}

function custom_wpcf7_form() {
    ?>
    <script>
    document.addEventListener('DOMContentLoaded', function() {
        document.querySelector('.calculator-form').addEventListener('wpcf7invalid', function(event) {
            // Удаляем все предыдущие ошибки
            const tips = event.detail.formElement.querySelectorAll('.wpcf7-not-valid-tip');
            tips.forEach(tip => {
            const existingTip = tip.parentNode.querySelector('.wpcf7-not-valid-tip');
            if (existingTip && Array.from(tip.parentNode.children).filter(child => 
                child.classList.contains('wpcf7-not-valid-tip')).length > 1) {
                tip.remove();
            }
            });

            // Отключаем кнопку на время валидации
            const submitBtn = event.detail.formElement.querySelector('.calculator-form__submit');
            if (submitBtn) {
            submitBtn.style.pointerEvents = 'none';
            submitBtn.style.opacity = '0.6';
            
            setTimeout(() => {
                submitBtn.style.pointerEvents = 'auto';
                submitBtn.style.opacity = '1';
            }, 1000);
            }
        });

        // Предотвращаем множественные клики
        document.addEventListener('wpcf7submit', function(event) {
            const submitBtn = event.detail.formElement.querySelector('.calculator-form__submit');
            if (submitBtn && event.detail.apiResponse.status === 'validation_failed') {
            submitBtn.disabled = false;
            }
        }, false);
    });
    </script>
    <?php
};
add_action('wp_footer', 'custom_wpcf7_form');

function custom_close_calculator_form() {
    ?>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const closeBtn = document.querySelector('.calculator_close');
            const shell = document.querySelector('.layout-shell');

            if (closeBtn && shell) {
                closeBtn.addEventListener('click', function() {
                    shell.style.display = 'none';
                });
            }
        });
    </script>
    <?php
};
add_action('wp_footer', 'custom_close_calculator_form');

add_action( 'admin_menu', 'my_contacts_add_admin_page' );
function my_contacts_add_admin_page() {
    add_options_page(
        'Контактная информация',     // заголовок страницы
        'Контактная информация',     // пункт в меню "Настройки"
        'manage_options',            // права
        'my-contacts',               // slug страницы
        'my_contacts_page_html'      // функция вывода HTML
    );
}

// Регистрируем опцию my_contacts
add_action( 'admin_init', 'my_contacts_register_settings' );
function my_contacts_register_settings() {
    register_setting(
        'my_contacts_group',   // группа настроек (должна совпадать с settings_fields)
        'my_contacts',         // имя опции в БД
        'my_contacts_sanitize' 
    );
}

function my_contacts_page_html() {
    if ( ! current_user_can( 'manage_options' ) ) {
        return;
    }

    $options = get_option( 'my_contacts', [] );
    ?>
    <div class="wrap">
        <h1>Контактная информация</h1>

        <form method="post" action="options.php">
            <?php
            // выводит nonce + скрытые поля для группы my_contacts_group
            settings_fields( 'my_contacts_group' );
            ?>

            <table class="form-table" role="presentation">
                <tr>
                    <th scope="row"><label for="my_phone1">Телефон 1</label></th>
                    <td>
                        <input type="text" id="my_phone1"
                               name="my_contacts[phone1]"
                               value="<?php echo esc_attr( $options['phone1'] ?? '' ); ?>"
                               class="regular-text">
                    </td>
                </tr>

                <tr>
                    <th scope="row"><label for="my_phone2">Телефон 2</label></th>
                    <td>
                        <input type="text" id="my_phone2"
                               name="my_contacts[phone2]"
                               value="<?php echo esc_attr( $options['phone2'] ?? '' ); ?>"
                               class="regular-text">
                    </td>
                </tr>

                <tr>
                    <th scope="row"><label for="my_email">E-mail</label></th>
                    <td>
                        <input type="email" id="my_email"
                               name="my_contacts[email]"
                               value="<?php echo esc_attr( $options['email'] ?? '' ); ?>"
                               class="regular-text">
                    </td>
                </tr>

                <tr>
                    <th scope="row"><label for="my_address">Адрес</label></th>
                    <td>
                        <input type="text" id="my_address"
                               name="my_contacts[address]"
                               value="<?php echo esc_attr( $options['address'] ?? '' ); ?>"
                               class="regular-text">
                    </td>
                </tr>

                <tr>
                    <th scope="row"><label for="my_map">Ссылка на карту</label></th>
                    <td>
                        <input type="url" id="my_map"
                            name="my_contacts[map]"
                            value="<?php echo esc_attr( $options['map'] ?? '' ); ?>"
                            class="regular-text">
                        <p class="description">Вставьте ссылку на Яндекс.Карты или Google Maps</p>
                    </td>
                </tr>

                <tr>
                    <th scope="row"><label for="my_vk">VK</label></th>
                    <td>
                        <input type="url" id="my_vk"
                               name="my_contacts[vk]"
                               value="<?php echo esc_attr( $options['vk'] ?? '' ); ?>"
                               class="regular-text">
                    </td>
                </tr>

                <tr>
                    <th scope="row"><label for="my_youtube">YouTube</label></th>
                    <td>
                        <input type="url" id="my_youtube"
                               name="my_contacts[youtube]"
                               value="<?php echo esc_attr( $options['youtube'] ?? '' ); ?>"
                               class="regular-text">
                    </td>
                </tr>

                <tr>
                    <th scope="row"><label for="my_ok">OK</label></th>
                    <td>
                        <input type="url" id="my_ok"
                               name="my_contacts[ok]"
                               value="<?php echo esc_attr( $options['ok'] ?? '' ); ?>"
                               class="regular-text">
                    </td>
                </tr>

                <tr>
                    <th scope="row"><label for="my_telegram">Telegram</label></th>
                    <td>
                        <input type="url" id="my_telegram"
                               name="my_contacts[telegram]"
                               value="<?php echo esc_attr( $options['telegram'] ?? '' ); ?>"
                               class="regular-text">
                    </td>
                </tr>

                <tr>
                    <th scope="row"><label for="my_messenger">Messenger</label></th>
                    <td>
                        <input type="url" id="my_messenger"
                               name="my_contacts[messenger]"
                               value="<?php echo esc_attr( $options['messenger'] ?? '' ); ?>"
                               class="regular-text">
                    </td>
                </tr>
            </table>

            <?php submit_button(); ?>
        </form>
    </div>
    <?php
};

function my_contacts_sanitize( $input ) {
    $output = [];

    // телефоны
    foreach ( [ 'phone1', 'phone2' ] as $key ) {
        if ( isset( $input[ $key ] ) ) {
            $output[ $key ] = sanitize_text_field( $input[ $key ] );
        }
    }

    // email
    if ( isset( $input['email'] ) ) {
        $output['email'] = sanitize_email( $input['email'] );
    }

    // адрес
    if ( isset( $input['address'] ) ) {
        $output['address'] = sanitize_text_field( $input['address'] );
    }

    // соцсети (URL)
    foreach ( [ 'vk', 'youtube', 'ok', 'telegram', 'messenger' ] as $key ) {
        if ( isset( $input[ $key ] ) ) {
            $output[ $key ] = esc_url_raw( $input[ $key ] );
        }
    }
    
    foreach ( [ 'vk', 'youtube', 'ok', 'telegram', 'messenger', 'map' ] as $key ) {
        if ( isset( $input[ $key ] ) ) {
            $output[ $key ] = esc_url_raw( $input[ $key ] );
        }
    }
    return $output;
};


if ( ! function_exists( 'my_tel_href' ) ) {
    function my_tel_href( $number ) {
        $digits = preg_replace( '/\D+/', '', $number ?? '' );
        if ( $digits === '' ) {
            return '';
        }

        if ( strlen( $digits ) === 11 && $digits[0] === '8' ) {
            $digits = '7' . substr( $digits, 1 );
        }

        return '+' . $digits;
    }
};

function my_get_contacts() {
    static $cache = null; // чтобы не дергать базу много раз за запрос

    if ( $cache !== null ) {
        return $cache;
    }

    $contacts = get_option( 'my_contacts', [] ); // берём из wp_options

    $phone1 = $contacts['phone1']  ?? '8 (800) 100-58-49';
    $phone2 = $contacts['phone2']  ?? '8 (928) 037-30-03';

    $cache = [
        'phone1'       => $phone1,
        'phone2'       => $phone2,
        'phone1_href'  => my_tel_href( $phone1 ),
        'phone2_href'  => my_tel_href( $phone2 ),
        'email'        => $contacts['email']    ?? '',
        'address'      => $contacts['address']  ?? 'Адрес клиники',
        'vk'           => $contacts['vk']       ?? '#',
        'youtube'      => $contacts['youtube']  ?? '#',
        'ok'           => $contacts['ok']       ?? '#',
        'telegram'     => $contacts['telegram'] ?? '#',
        'messenger'    => $contacts['messenger'] ?? '#',
        'map'          => $contacts['map']      ?? '#',
    ];


    return $cache;
};

function open_more_btn() {
    ?>
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            document.querySelectorAll('.cat-quote-container').forEach(function (container) {
                const btn = container.querySelector('.cat-quote-btn');
                const more = container.querySelector('.cat-quote-text--more');

                if (!btn || !more) return;

                btn.addEventListener('click', function () {
                    const isVisible = more.classList.toggle('is-visible');
                    btn.textContent = isVisible ? 'скрыть' : 'читать полностью';
                });
            });

            document.querySelectorAll('.addiction__right').forEach(function (container) {
                const btn = container.querySelector('.addiction__btn--secondary');
                const more = container.querySelector('.addiction__text--more');

                if (!btn || !more) return;

                btn.addEventListener('click', function () {
                    const isVisible = more.classList.toggle('is-visible');
                    btn.textContent = isVisible ? 'Скрыть' : 'Читать подробнее';
                });
            });
        });
    </script>
    <?php
};
add_action('wp_footer', 'open_more_btn');

function sumbit_lock_cf7() {
    // Подключаем только если активен Contact Form 7
    if ( function_exists( 'wpcf7' ) ) {
        wp_enqueue_script(
            'cf7-submit-lock',
            get_stylesheet_directory_uri() . '/js/cf7-submit-lock.js',
            array( 'jquery' ),
            null,
            true // грузить перед </body>
        );
    }
}
add_action( 'wp_enqueue_scripts', 'sumbit_lock_cf7' );

function custom_search_posts_per_page( $query ) {
    if ( ! is_admin() && $query->is_main_query() && $query->is_search() ) {
        $query->set( 'posts_per_page', 12 );
    }
}
add_action( 'pre_get_posts', 'custom_search_posts_per_page' );

add_shortcode( 'circle_pagination_search', function ( $atts , $content = null ) {
    $atts = shortcode_atts(
        array(
            'total'   => 1,
            'current' => 1,
        ),
        $atts,
        'circle_pagination_search'
    );

    $total   = (int) $atts['total'];
    $current = (int) $atts['current'];

    if ( $total < 2 ) {
        return '';
    }

    // Проверяем, находимся ли на странице поиска
    if ( is_search() ) {
        $base_url = home_url( '/' );
        $search_query = get_search_query();
    } else {
        $base_url = get_permalink();
        $base_url = preg_replace( '~/page/[0-9]+/?$~', '', $base_url );
        $base_url = trailingslashit( $base_url );
        $search_query = '';
    }

    $output = '<div class="circle-pagination">';

    for ( $i = 1; $i <= $total; $i++ ) {
        $classes = array( 'circle-pagination__item' );
        if ( $i === $current ) {
            $classes[] = 'circle-pagination__item--active';
        }

        // Формируем URL в зависимости от типа страницы
        if ( is_search() ) {
            if ( $i === 1 ) {
                $url = add_query_arg( 's', $search_query, $base_url );
            } else {
                $url = add_query_arg( 's', $search_query, trailingslashit( $base_url . 'page/' . $i ) );
            }
        } else {
            if ( $i === 1 ) {
                $url = $base_url;                
            } else {
                $url = trailingslashit( $base_url . 'page/' . $i );
            }
        }

        $output .= '<a class="' . esc_attr( implode( ' ', $classes ) ) . '" href="' . esc_url( $url ) . '">';
        $output .= esc_html( $i );
        $output .= '</a>';
    }

    $output .= '</div>';

    return $output;
} );


function add_modal_form_script() {
?>
    <script>
        (function () {

        function formatPhone(value) {
            let numbers = value.replace(/\D/g, '');
            if (numbers.length > 11) numbers = numbers.slice(0, 11);

            let result = '+7';
            if (numbers.length > 1) {
            result += ' (' + numbers.substring(1, 4);
            if (numbers.length >= 4) result += ') ' + numbers.substring(4, 7);
            if (numbers.length >= 7) result += '-' + numbers.substring(7, 9);
            if (numbers.length >= 9) result += '-' + numbers.substring(9, 11);
            }
            return result;
        }

        function initPhoneMask(form) {
            const phoneInput = form.querySelector('input[type="tel"].input-field:not([data-mask-init])');
            if (!phoneInput) return;

            phoneInput.dataset.maskInit = 'true';

            phoneInput.addEventListener('beforeinput', function (e) {
            if (e.inputType === 'insertText' && !/^\d$/.test(e.data)) {
                e.preventDefault();
            }
            });

            phoneInput.addEventListener('keydown', function (e) {
            if (e.key === 'Backspace') {
                e.preventDefault();
                let numbers = this.value.replace(/\D/g, '');
                numbers = numbers.slice(0, -1);
                this.value = formatPhone(numbers);
            }
            });

            phoneInput.addEventListener('input', function () {
            const numbers = this.value.replace(/\D/g, '');
            this.value = formatPhone(numbers);
            });

            phoneInput.addEventListener('focus', function () {
            if (!this.value) this.value = '+7 (';
            });

            phoneInput.addEventListener('blur', function () {
            if (this.value === '+7 (') this.value = '';
            });
        }

        function initCheckboxLock(form) {
            const checkbox = form.querySelector('input[name="consent-1"]:not([data-checkbox-init])');
            if (!checkbox) return;

            const submitButton = form.querySelector('.calculator-form__submit, input[type="submit"], button[type="submit"]');
            if (!submitButton) return;

            checkbox.dataset.checkboxInit = 'true';

            function toggleButton() {
            if (checkbox.checked) {
                submitButton.disabled = false;
                submitButton.style.opacity = '1';
                submitButton.style.cursor = 'pointer';
                submitButton.classList.remove('disabled');
            } else {
                submitButton.disabled = true;
                submitButton.style.opacity = '0.5';
                submitButton.style.cursor = 'not-allowed';
                submitButton.classList.add('disabled');
            }
            }

            toggleButton();
            checkbox.addEventListener('change', toggleButton);
        }

        function initForms() {
            document.querySelectorAll('.wpcf7-form').forEach(form => {
            initPhoneMask(form);
            initCheckboxLock(form);
            });
        }

        // Первичная инициализация
        initForms();

        // Для модалок / динамического DOM
        const interval = setInterval(initForms, 150);

        setTimeout(() => clearInterval(interval), 10000);

        })();
    </script>
<?php
}
add_action('wp_footer', 'add_modal_form_script');

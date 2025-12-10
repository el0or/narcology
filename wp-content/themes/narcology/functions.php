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
            
            closeBtn.addEventListener('click', function() {
                shell.style.display = 'none';
            });
        });
    </script>
    <?php
};
add_action('wp_footer', 'custom_close_calculator_form');
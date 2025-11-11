
<?php
if ( ! defined('ABSPATH') ) { exit; }

if ( ! defined('NARCOLOGY_VERSION') ) {
  define('NARCOLOGY_VERSION', wp_get_theme()->get('Version'));
}

add_action('after_setup_theme', function () {
  add_theme_support('title-tag');
  add_theme_support('post-thumbnails');
  add_theme_support('html5', ['search-form','gallery','caption','comment-list','comment-form']);
  register_nav_menus([
    'primary' => __('Primary Menu', 'narcology')
  ]);
});

add_action('wp_enqueue_scripts', function () {
  $dist_css = get_stylesheet_directory() . '/assets/css/main.css';
  $dist_js  = get_stylesheet_directory_uri() . '/assets/js/main.js';

  $css_ver = file_exists($dist_css) ? filemtime($dist_css) : NARCOLOGY_VERSION;
  wp_enqueue_style('narcology-styles', get_stylesheet_directory_uri() . '/assets/css/main.css', [], $css_ver);

  wp_enqueue_script('narcology-main', $dist_js, [], NARCOLOGY_VERSION, true);
});

require_once get_template_directory() . '/inc/shortcodes.php';

//Header nav

class Only_Links_Walker extends Walker_Nav_Menu {
    function start_el( &$output, $item, $depth = 0, $args = null, $id = 0 ) {
        $url   = ! empty( $item->url ) ? esc_attr( $item->url ) : '#';
        $title = esc_html( $item->title );
        $output .= "<a href=\"{$url}\">{$title}</a>";
    }
}


function theme_register_menus() {
    register_nav_menus([
        'header_menu' => 'Меню в шапке (top-menu)',
        'middle_menu' => 'Среднее меню (middle-menu)',
        'footer_menu' => 'Меню футера (footer-menu)',
        'footer_low_menu' => 'Нижнее меню футера (footer-low-menu)',
    ]);
}
add_action('init', 'theme_register_menus');

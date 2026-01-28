<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('doctor_slide', function ($atts, $content = null) {
    $parts = array_map('trim', explode('|', (string) $content, 2));
    $name = $parts[0] ?? '';
    $img  = isset($parts[1]) ? trim($parts[1]) : '';

    $atts = shortcode_atts([
        'link' => '/doctor-profile/', // значение по умолчанию
    ], $atts, 'doctor_slide');

    if ($img === '') {
        return '';
    }

    $img_url = home_url('/' . ltrim($img, '/'));
    $url_href = esc_url($atts['link']);

    return '
        <div class="swiper-slide">
            <a href="' . $url_href . '">
                <img src="' . esc_url($img_url) . '" alt="' . esc_attr($name) . '" />
            </a>
        </div>
    ';
});

add_shortcode('doctors_slider_title', function ($atts, $content = null) {
    return '<!--DOCTORS_SLIDER_TITLE-->' . do_shortcode($content) . '<!--/DOCTORS_SLIDER_TITLE-->';
});


add_shortcode('doctors_slider', function ($atts, $content = null) {
    $title = 'Врачи клиники';
    if (preg_match('/<!--DOCTORS_SLIDER_TITLE-->(.*?)<!--\/DOCTORS_SLIDER_TITLE-->/s', $content, $matches)) {
        $title = trim($matches[1]);
        $content = str_replace($matches[0], '', $content);
    }

    $slides_html = do_shortcode($content);

    if (trim($slides_html) === '') {
        return '';
    }

    ob_start();
    ?>
    <section class="container_section">

        <?php if (!empty($title)) : ?>
            <h2 class="section-title-h2">
                <?php echo esc_html($title); ?>
            </h2>
        <?php endif; ?>

        <div class="doctors-cards">
            <div class="swiper doctorsSwiper">
                <div class="swiper-wrapper">
                    <?php echo $slides_html; ?>
                </div>
            </div>
        </div>
    </section>
    <?php
    return ob_get_clean();
});


<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('doctor_slide', function ($atts, $content = null) {
    $parts = array_map('trim', explode('|', (string) $content, 2));
    $name = $parts[0] ?? '';
    $img = isset($parts[1]) ? trim($parts[1]) : '';

    if ($img === '') {
        return '';
    }

    $img_url = home_url('/' . ltrim($img, '/'));

    ob_start();
    ?>
    <div class="swiper-slide">
        <a href="#">
            <img src="<?php echo esc_url($img_url); ?>" alt="<?php echo esc_attr($name); ?>" />
        </a>
    </div>
    <?php return ob_get_clean();
});

add_shortcode('doctors_slider', function ($atts, $content = null) {
    $slides_html = do_shortcode($content);

    if (trim($slides_html) === '') {
        return '';
    }

    ob_start();
    ?>
    <section class="container_section">
        <h2 class="section-title-h2">ВРАЧИ КЛИНИКИ</h2>

        <div class="doctors-cards">
            <div class="swiper doctorsSwiper">
                <div class="swiper-wrapper">
                    <?php echo $slides_html; ?>
                </div>
            </div>
        </div>
    </section>
    <?php return ob_get_clean();
});

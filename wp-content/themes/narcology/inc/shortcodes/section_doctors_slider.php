<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('doctors_slider', function ($atts, $content = null) {
    ob_start();
    ?>
    <section class="container_section">
        <h2 class="section-title-h2">ВРАЧИ КЛИНИКИ</h2>

        <div class="doctors-cards">
            <div class="swiper doctorsSwiper">
                <div class="swiper-wrapper">
                    <div class="swiper-slide">
                        <a href="#">
                            <img src="<?php echo esc_url(get_template_directory_uri() . '/assets/images/doctors/doctor1.png'); ?>" alt="Денис Кузнецов" />
                        </a>
                    </div>
                    <div class="swiper-slide">
                        <a href="#">
                            <img src="<?php echo esc_url(get_template_directory_uri() . '/assets/images/doctors/doctor2.png'); ?>" alt="Валерия Бодикова" />
                        </a>
                    </div>
                    <div class="swiper-slide">
                        <a href="#">
                            <img src="<?php echo esc_url(get_template_directory_uri() . '/assets/images/doctors/doctor3.png'); ?>" alt="Галина Кузнецова" />
                        </a>
                    </div>
                    <div class="swiper-slide">
                        <a href="#">
                            <img src="<?php echo esc_url(get_template_directory_uri() . '/assets/images/doctors/doctor4.png'); ?>" alt="Артём Петровский" />
                        </a>
                    </div>
                    <div class="swiper-slide">
                        <a href="#">
                            <img src="<?php echo esc_url(get_template_directory_uri() . '/assets/images/doctors/doctor5.png'); ?>" alt="Евгений Гликин" />
                        </a>
                    </div>
                    <div class="swiper-slide">
                        <a href="#">
                            <img src="<?php echo esc_url(get_template_directory_uri() . '/assets/images/doctors/doctor6.png'); ?>" alt="Трофимова Вероника" />
                        </a>
                    </div>
                    <div class="swiper-slide">
                        <a href="#">
                            <img src="<?php echo esc_url(get_template_directory_uri() . '/assets/images/doctors/doctor7.png'); ?>" alt="Юрий Ульянов" />
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <?php
    return ob_get_clean();
});
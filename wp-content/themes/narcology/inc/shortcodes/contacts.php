<?php
if ( ! defined('ABSPATH') ) exit;

function alc_get_contact_icon( $key ) {
    $icons = [
        'phone'  => '<svg viewBox="0 0 24 24" class="contactIcon contactIcon--phone" aria-hidden="true"><path d="M6.6 10.8c1.2 2.3 3.1 4.2 5.4 5.4l1.8-1.8a1 1 0 0 1 1.0-.24 11 11 0 0 0 3.5.56 1 1 0 0 1 1 1v3.1a1 1 0 0 1-1 1A17.9 17.9 0 0 1 3 5a1 1 0 0 1 1-1h3.1a1 1 0 0 1 1 1 11 11 0 0 0 .56 3.5 1 1 0 0 1-.24 1.0l-1.82 1.3z"></path></svg>',
        'address'=> '<svg viewBox="0 0 24 24" class="contactIcon contactIcon--address" aria-hidden="true"><path d="M12 2a7 7 0 0 0-7 7c0 4.4 7 13 7 13s7-8.6 7-13a7 7 0 0 0-7-7zm0 9.5a2.5 2.5 0 1 1 0-5 2.5 2.5 0 0 1 0 5z"></path></svg>',
        'email'  => '<svg viewBox="0 0 24 24" class="contactIcon contactIcon--email" aria-hidden="true"><path d="M4 4h16a2 2 0 0 1 2 2v12a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2zm0 2v.2l8 5 8-5V6H4zm16 2.8-7.6 4.75a1.5 1.5 0 0 1-1.6 0L4 8.8V18h16V8.8z"></path></svg>',
        'time'   => '<svg viewBox="0 0 24 24" class="contactIcon contactIcon--time" aria-hidden="true"><path d="M12 2a10 10 0 1 0 .001 20.001A10 10 0 0 0 12 2zm0 2a8 8 0 1 1 0 16 8 8 0 0 1 0-16zm-.5 3a1 1 0 0 1 1 1v4.3l3 1.8a1 1 0 1 1-1 1.7l-3.5-2.1A1 1 0 0 1 11 13V8a1 1 0 0 1 .5-1z"></path></svg>',
    ];

    return $icons[ $key ] ?? '';
}

add_shortcode('screen_contacts', function ($atts, $content = null) {
    $content = do_shortcode($content);

    return '
        <div class="contacts">
            <div class="contactsWrapper">
               '. $content .'
            </div>
        </div>';
});

add_shortcode('screen_contacts_info', function ($atts, $content = null) {
    $content = do_shortcode($content);

    return '
        <div class="contactsInfo">
            '. $content .'
        </div>';
});

add_shortcode('screen_contacts_item', function ($atts, $content = null) {
    $atts = shortcode_atts([
        'icon' => '',
    ], $atts, 'screen_contacts_item');

    $content = do_shortcode($content);
    $icon_svg = $atts['icon'] ? alc_get_contact_icon( $atts['icon'] ) : '';

    return '
        <div class="contactsInfoItem">
            '. $icon_svg .'
            <div class="contactsInfoItemContent">
                '. $content .'
            </div>
        </div>';
});

add_shortcode('screen_contacts_text', function ($atts, $content = null) {
    $content = do_shortcode($content);

    return '
        <div class="contactsText">
            <a>'. $content .'</a>
        </div>';
});

add_shortcode('screen_contacts_title', function($atts, $content = null) {
    return '<h2 class="contactsTitle">'. esc_html($content) .'</h2>';
});

add_shortcode('screen_contacts_subtitle', function($atts, $content = null) {
    return '<p class="contactsSubtitle">'. esc_html($content) .'</p>';
});

/**
 * Шорткод Яндекс‑карты.
 * Пример заполнения атрибутов из админки: center, zoom, height, api_key и т.п.
 * Использование:
 * [screen_contacts_map center="55.7532,37.6225" zoom="12" height="400"]
 */
add_shortcode('screen_contacts_map', function( $atts ) {
    $atts = shortcode_atts([
        'center' => '55.7532,37.6225',
        'zoom'   => '12',
        'height' => '400',
        'id'     => 'yandex-map',
    ], $atts, 'screen_contacts_map');

    $center = esc_attr($atts['center']);
    $zoom   = intval($atts['zoom']);
    $height = intval($atts['height']);
    $id     = esc_attr($atts['id']);

    ob_start(); ?>
    <div class="contactsMapWrapper">
        <div id="<?php echo $id; ?>" style="width:100%;height:<?php echo $height; ?>px;"></div>
    </div>
    <script>
        if (typeof ymaps === 'undefined') {
            (function(d, s, id){
                var js, fjs = d.getElementsByTagName(s)[0];
                if (d.getElementById(id)) return;
                js = d.createElement(s); js.id = id;
                js.src = "https://api-maps.yandex.ru/2.1/?lang=ru_RU";
                fjs.parentNode.insertBefore(js, fjs);
            }(document, 'script', 'yandex-maps-api'));
        }
        document.addEventListener('DOMContentLoaded', function() {
            function initYandexMap_<?php echo $id; ?>() {
                if (typeof ymaps === 'undefined') return;
                ymaps.ready(function () {
                    var coords = "<?php echo $center; ?>".split(',');
                    var map = new ymaps.Map("<?php echo $id; ?>", {
                        center: [parseFloat(coords[0]), parseFloat(coords[1])],
                        zoom: <?php echo $zoom; ?>
                    });
                    map.geoObjects.add(new ymaps.Placemark(map.getCenter(), {}, {
                        preset: 'islands#blueDotIcon'
                    }));
                });
            }
            if (typeof ymaps !== 'undefined') {
                initYandexMap_<?php echo $id; ?>();
            } else {
                document.getElementById('yandex-maps-api').addEventListener('load', initYandexMap_<?php echo $id; ?>);
            }
        });
    </script>
    <?php
    return ob_get_clean();
});

// src="https://yandex.ru/map-widget/v1/?um=constructor%3A89d97b50c6f08748ae78e610841b58ad1b654ecdde2ce72bdf5289dc853f9ef3&amp;source=constructor"

// добавление по ссылке
add_shortcode('yandex_map_iframe', function($atts) {
    $atts = shortcode_atts([
        'src'    => '',
        'height' => '350',
    ], $atts, 'yandex_map_iframe');

    if (empty($atts['src'])) {
        return '';
    }

    $src    = esc_url($atts['src']);
    $height = intval($atts['height']);

    return '<div class="contactsMapWrapper">
                <iframe src="'. $src .'" width="100%" height="'. $height .'" frameborder="0"></iframe>
            </div>';
});

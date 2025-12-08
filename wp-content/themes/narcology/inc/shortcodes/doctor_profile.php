<?php
if (!defined('ABSPATH')) {
    exit();
}

add_shortcode('doctor-profile', function () {
    $img = home_url('/wp-content/themes/narcology/assets/images/doctors/doctor-profile.png');

    ob_start();
    ?>
    <section class="container_section doctor-profile">
        <div class="doctor-profile__grid">
            <div class="doctor-profile__card">
                <div class="doctor-profile__photo">
                    <img src="<?php echo esc_url($img); ?>" alt="Денис Кузнецов">
                    <span class="doctor-profile__photo-gradient"></span>
                    <div class="doctor-profile__rating">
                        <span class="doctor-profile__rating-value">4,9</span>
                        <span class="doctor-profile__rating-stars">★★★★★</span>
                    </div>
                </div>
            </div>

            <div class="doctor-profile__content">
                <div class="doctor-profile__header">
                    <span class="doctor-profile__accent"></span>
                    <div>
                        <div class="doctor-profile__name">Денис Кузнецов</div>
                        <div class="doctor-profile__role">Нарколог</div>
                    </div>
                </div>

                <div class="doctor-profile__meta">
                    <div class="doctor-profile__meta-item">
                        <div class="doctor-profile__meta-label">Категория:</div>
                        <div class="doctor-profile__meta-value">Высшая</div>
                    </div>
                    <div class="doctor-profile__meta-divider"></div>
                    <div class="doctor-profile__meta-item">
                        <div class="doctor-profile__meta-label">Опыт:</div>
                        <div class="doctor-profile__meta-value">6 года</div>
                    </div>
                    <div class="doctor-profile__meta-divider"></div>
                    <div class="doctor-profile__meta-item">
                        <div class="doctor-profile__meta-label">Прямая почта врача :</div>
                        <div class="doctor-profile__meta-value">name@clinica.ru</div>
                    </div>
                </div>

                <p class="doctor-profile__excerpt">
                    Врач клиники “Название”, Краснодар<br><br>
                    Молодой и целеустремлённый специалист, посвятивший себя помощи людям, сталкивающимся с зависимостями. Шефиха Диляверовна сочетает современные медицинские знания и эмпатию, что помогает пациентам чувствовать поддержку и веру в выздоровление.
                </p>

                <button type="button" class="doctor-profile__button">Заказаться на прием</button>
            </div>
        </div>

        <div class="doctor-profile__schedule">
            <div class="doctor-profile__schedule-title">Часы приемы</div>
            <div class="doctor-profile__schedule-card">
                <div class="doctor-profile__schedule-row">
                    <div class="doctor-profile__schedule-day">ПН</div>
                    <div class="doctor-profile__schedule-time">08:00-20:00</div>
                </div>
                <div class="doctor-profile__schedule-row">
                    <div class="doctor-profile__schedule-day">ВТ</div>
                    <div class="doctor-profile__schedule-time">13:00-17:30</div>
                </div>
                <div class="doctor-profile__schedule-row">
                    <div class="doctor-profile__schedule-day">СР</div>
                    <div class="doctor-profile__schedule-time">10:00-20:00</div>
                </div>
                <div class="doctor-profile__schedule-row">
                    <div class="doctor-profile__schedule-day">ЧТ</div>
                    <div class="doctor-profile__schedule-time">08:00-20:00</div>
                </div>
                <div class="doctor-profile__schedule-row">
                    <div class="doctor-profile__schedule-day">ПТ</div>
                    <div class="doctor-profile__schedule-time">08:00-20:00</div>
                </div>
                <div class="doctor-profile__schedule-row">
                    <div class="doctor-profile__schedule-day">СБ</div>
                    <div class="doctor-profile__schedule-time">Выходной</div>
                </div>
                <div class="doctor-profile__schedule-row">
                    <div class="doctor-profile__schedule-day">ВС</div>
                    <div class="doctor-profile__schedule-time">Выходной</div>
                </div>
            </div>
        </div>

        <div class="doctor-profile__tabs">
            <button type="button" class="doctor-profile__tab doctor-profile__tab--active" data-tab="about">О Враче</button>
            <button type="button" class="doctor-profile__tab" data-tab="education">образование и опыт</button>
            <button type="button" class="doctor-profile__tab" data-tab="documents">документы</button>
            <button type="button" class="doctor-profile__tab" data-tab="reviews">отзывы</button>
        </div>

        <div class="doctor-profile__tabs-content">
            <div class="doctor-profile__tab-panel doctor-profile__tab-panel--active" data-panel="about">
                <div class="doctor-profile__text">
                    Зависимость — состояние, когда человек психологически и физически испытывает сильное желание или потребность в конкретном объекте. Стадии алкоголизма соответственно включают в себя постепенную алкогольную зависимость от спиртных напитков. Она может быть больше или меньше. Употребление этанола помогает справиться со стрессом или временно улучшить состояние, приводящее к появлению абстинентного синдрома. Сильно этому подвержены мужчины из-за устройства ДНК, но есть доля неумеренно пьющих и среди женщин.
                    <br><br>
                    Другие названия заболевания: алкогольная аддикция, алкоголизм, этилизм. Основные симптомы: чрезмерное употребление большого количества спиртного, отсутствие меры, абстиненция (нервозность, тошнота, потряхивание, бессонница), увеличение толерантности к крепким напиткам, игнорирование негативных последствий. Лечением занимается: врач-психотерапевт, психиатр, нарколог.
                </div>
            </div>

            <div class="doctor-profile__tab-panel" data-panel="education">
                <div class="doctor-profile__text">
                    Образование и профессиональный опыт врача играют ключевую роль в качестве медицинской помощи. Специалист с высшим медицинским образованием и многолетним опытом работы способен эффективно диагностировать и лечить различные формы зависимостей.
                    <br><br>
                    Профессиональная подготовка включает глубокое изучение наркологии, психиатрии и психотерапии, что позволяет комплексно подходить к решению проблем пациентов.
                </div>
            </div>

            <div class="doctor-profile__tab-panel" data-panel="documents">
                <div class="doctor-profile__text">
                    Все необходимые документы, подтверждающие квалификацию и право на ведение медицинской деятельности, находятся в открытом доступе. Врач имеет действующие лицензии и сертификаты, которые регулярно обновляются в соответствии с требованиями законодательства.
                </div>
            </div>

            <div class="doctor-profile__tab-panel" data-panel="reviews">
                <div class="doctor-profile__text">
                    Отзывы пациентов являются важным показателем качества медицинских услуг. Многие пациенты отмечают профессионализм, внимательность и индивидуальный подход к каждому случаю. Положительные результаты лечения подтверждают эффективность применяемых методик.
                </div>
            </div>
        </div>
    </section>
    <?php return ob_get_clean();
});

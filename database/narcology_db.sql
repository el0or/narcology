-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Хост: MySQL-5.7:3306
-- Время создания: Ноя 18 2025 г., 08:57
-- Версия сервера: 5.7.44
-- Версия PHP: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `narcology.local`
--

-- --------------------------------------------------------

--
-- Структура таблицы `wp_commentmeta`
--

CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint(20) UNSIGNED NOT NULL,
  `comment_id` bigint(20) UNSIGNED NOT NULL DEFAULT '0',
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `wp_comments`
--

CREATE TABLE `wp_comments` (
  `comment_ID` bigint(20) UNSIGNED NOT NULL,
  `comment_post_ID` bigint(20) UNSIGNED NOT NULL DEFAULT '0',
  `comment_author` tinytext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `comment_author_email` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `comment_karma` int(11) NOT NULL DEFAULT '0',
  `comment_approved` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_type` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'comment',
  `comment_parent` bigint(20) UNSIGNED NOT NULL DEFAULT '0',
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Дамп данных таблицы `wp_comments`
--

INSERT INTO `wp_comments` (`comment_ID`, `comment_post_ID`, `comment_author`, `comment_author_email`, `comment_author_url`, `comment_author_IP`, `comment_date`, `comment_date_gmt`, `comment_content`, `comment_karma`, `comment_approved`, `comment_agent`, `comment_type`, `comment_parent`, `user_id`) VALUES
(1, 1, 'Комментатор WordPress', 'wapuu@wordpress.example', 'https://ru.wordpress.org/', '', '2025-11-10 14:56:24', '2025-11-10 11:56:24', 'Hi, this is a comment.\nTo get started with moderating, editing, and deleting comments, please visit the Comments screen in the dashboard.\nCommenter avatars come from <a href=\"https://ru.gravatar.com/\">Gravatar</a>.', 0, '1', '', 'comment', 0, 0);

-- --------------------------------------------------------

--
-- Структура таблицы `wp_links`
--

CREATE TABLE `wp_links` (
  `link_id` bigint(20) UNSIGNED NOT NULL,
  `link_url` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_name` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_image` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_target` varchar(25) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_description` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_visible` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'Y',
  `link_owner` bigint(20) UNSIGNED NOT NULL DEFAULT '1',
  `link_rating` int(11) NOT NULL DEFAULT '0',
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_notes` mediumtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `link_rss` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `wp_options`
--

CREATE TABLE `wp_options` (
  `option_id` bigint(20) UNSIGNED NOT NULL,
  `option_name` varchar(191) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `option_value` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `autoload` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'yes'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Дамп данных таблицы `wp_options`
--

INSERT INTO `wp_options` (`option_id`, `option_name`, `option_value`, `autoload`) VALUES
(1, 'cron', 'a:9:{i:1763434584;a:1:{s:34:\"wp_privacy_delete_old_export_files\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1763466984;a:2:{s:30:\"wp_site_health_scheduled_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}s:32:\"recovery_mode_clean_expired_keys\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1763467000;a:3:{s:19:\"wp_scheduled_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:25:\"delete_expired_transients\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:21:\"wp_update_user_counts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1763467006;a:1:{s:30:\"wp_scheduled_auto_draft_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1763470583;a:1:{s:16:\"wp_version_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1763472383;a:1:{s:17:\"wp_update_plugins\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1763474183;a:1:{s:16:\"wp_update_themes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1763987308;a:1:{s:30:\"wp_delete_temp_updater_backups\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}s:7:\"version\";i:2;}', 'on'),
(2, 'siteurl', 'http://narcology.local', 'on'),
(3, 'home', 'http://narcology.local', 'on'),
(4, 'blogname', 'Наркология', 'on'),
(5, 'blogdescription', '', 'on'),
(6, 'users_can_register', '0', 'on'),
(7, 'admin_email', 'igor050406@mail.ru', 'on'),
(8, 'start_of_week', '1', 'on'),
(9, 'use_balanceTags', '0', 'on'),
(10, 'use_smilies', '1', 'on'),
(11, 'require_name_email', '1', 'on'),
(12, 'comments_notify', '1', 'on'),
(13, 'posts_per_rss', '10', 'on'),
(14, 'rss_use_excerpt', '0', 'on'),
(15, 'mailserver_url', 'mail.example.com', 'on'),
(16, 'mailserver_login', 'login@example.com', 'on'),
(17, 'mailserver_pass', '', 'on'),
(18, 'mailserver_port', '110', 'on'),
(19, 'default_category', '1', 'on'),
(20, 'default_comment_status', 'open', 'on'),
(21, 'default_ping_status', 'open', 'on'),
(22, 'default_pingback_flag', '1', 'on'),
(23, 'posts_per_page', '10', 'on'),
(24, 'date_format', 'd.m.Y', 'on'),
(25, 'time_format', 'H:i', 'on'),
(26, 'links_updated_date_format', 'd.m.Y H:i', 'on'),
(27, 'comment_moderation', '0', 'on'),
(28, 'moderation_notify', '1', 'on'),
(29, 'permalink_structure', '/%year%/%monthnum%/%day%/%postname%/', 'on'),
(30, 'rewrite_rules', 'a:98:{s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:17:\"^wp-sitemap\\.xsl$\";s:36:\"index.php?sitemap-stylesheet=sitemap\";s:23:\"^wp-sitemap-index\\.xsl$\";s:34:\"index.php?sitemap-stylesheet=index\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:47:\"category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:42:\"category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:23:\"category/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:35:\"category/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:17:\"category/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:44:\"tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:39:\"tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:20:\"tag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:32:\"tag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:14:\"tag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:45:\"type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:40:\"type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:21:\"type/([^/]+)/embed/?$\";s:44:\"index.php?post_format=$matches[1]&embed=true\";s:33:\"type/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?post_format=$matches[1]&paged=$matches[2]\";s:15:\"type/([^/]+)/?$\";s:33:\"index.php?post_format=$matches[1]\";s:12:\"robots\\.txt$\";s:18:\"index.php?robots=1\";s:13:\"favicon\\.ico$\";s:19:\"index.php?favicon=1\";s:12:\"sitemap\\.xml\";s:24:\"index.php??sitemap=index\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:32:\"feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:27:\"(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:8:\"embed/?$\";s:21:\"index.php?&embed=true\";s:20:\"page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:27:\"comment-page-([0-9]{1,})/?$\";s:39:\"index.php?&page_id=63&cpage=$matches[1]\";s:41:\"comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:36:\"comments/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:17:\"comments/embed/?$\";s:21:\"index.php?&embed=true\";s:44:\"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:39:\"search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:20:\"search/(.+)/embed/?$\";s:34:\"index.php?s=$matches[1]&embed=true\";s:32:\"search/(.+)/page/?([0-9]{1,})/?$\";s:41:\"index.php?s=$matches[1]&paged=$matches[2]\";s:14:\"search/(.+)/?$\";s:23:\"index.php?s=$matches[1]\";s:47:\"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:42:\"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:23:\"author/([^/]+)/embed/?$\";s:44:\"index.php?author_name=$matches[1]&embed=true\";s:35:\"author/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?author_name=$matches[1]&paged=$matches[2]\";s:17:\"author/([^/]+)/?$\";s:33:\"index.php?author_name=$matches[1]\";s:69:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:45:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:74:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:39:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:63:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:56:\"([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:51:\"([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:32:\"([0-9]{4})/([0-9]{1,2})/embed/?$\";s:58:\"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true\";s:44:\"([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:26:\"([0-9]{4})/([0-9]{1,2})/?$\";s:47:\"index.php?year=$matches[1]&monthnum=$matches[2]\";s:43:\"([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:38:\"([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:19:\"([0-9]{4})/embed/?$\";s:37:\"index.php?year=$matches[1]&embed=true\";s:31:\"([0-9]{4})/page/?([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&paged=$matches[2]\";s:13:\"([0-9]{4})/?$\";s:26:\"index.php?year=$matches[1]\";s:58:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:68:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:88:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:83:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:83:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:64:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:53:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/embed/?$\";s:91:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&embed=true\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/trackback/?$\";s:85:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&tb=1\";s:77:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:97:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&feed=$matches[5]\";s:72:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:97:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&feed=$matches[5]\";s:65:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/page/?([0-9]{1,})/?$\";s:98:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&paged=$matches[5]\";s:72:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)/comment-page-([0-9]{1,})/?$\";s:98:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&cpage=$matches[5]\";s:61:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/([^/]+)(?:/([0-9]+))?/?$\";s:97:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&name=$matches[4]&page=$matches[5]\";s:47:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:57:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:77:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:72:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:72:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:53:\"[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/comment-page-([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&cpage=$matches[4]\";s:51:\"([0-9]{4})/([0-9]{1,2})/comment-page-([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&cpage=$matches[3]\";s:38:\"([0-9]{4})/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&cpage=$matches[2]\";s:27:\".?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\".?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\".?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:20:\"(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:40:\"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:35:\"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:28:\"(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:35:\"(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:24:\"(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";}', 'on'),
(31, 'hack_file', '0', 'on'),
(32, 'blog_charset', 'UTF-8', 'on'),
(33, 'moderation_keys', '', 'off'),
(34, 'active_plugins', 'a:0:{}', 'on'),
(35, 'category_base', '', 'on'),
(36, 'ping_sites', 'https://rpc.pingomatic.com/', 'on'),
(37, 'comment_max_links', '2', 'on'),
(38, 'gmt_offset', '3', 'on'),
(39, 'default_email_category', '1', 'on'),
(40, 'recently_edited', '', 'off'),
(41, 'template', 'narcology', 'on'),
(42, 'stylesheet', 'narcology', 'on'),
(43, 'comment_registration', '0', 'on'),
(44, 'html_type', 'text/html', 'on'),
(45, 'use_trackback', '0', 'on'),
(46, 'default_role', 'subscriber', 'on'),
(47, 'db_version', '60421', 'on'),
(48, 'uploads_use_yearmonth_folders', '1', 'on'),
(49, 'upload_path', '', 'on'),
(50, 'blog_public', '1', 'on'),
(51, 'default_link_category', '2', 'on'),
(52, 'show_on_front', 'page', 'on'),
(53, 'tag_base', '', 'on'),
(54, 'show_avatars', '1', 'on'),
(55, 'avatar_rating', 'G', 'on'),
(56, 'upload_url_path', '', 'on'),
(57, 'thumbnail_size_w', '150', 'on'),
(58, 'thumbnail_size_h', '150', 'on'),
(59, 'thumbnail_crop', '1', 'on'),
(60, 'medium_size_w', '300', 'on'),
(61, 'medium_size_h', '300', 'on'),
(62, 'avatar_default', 'mystery', 'on'),
(63, 'large_size_w', '1024', 'on'),
(64, 'large_size_h', '1024', 'on'),
(65, 'image_default_link_type', 'none', 'on'),
(66, 'image_default_size', '', 'on'),
(67, 'image_default_align', '', 'on'),
(68, 'close_comments_for_old_posts', '0', 'on'),
(69, 'close_comments_days_old', '14', 'on'),
(70, 'thread_comments', '1', 'on'),
(71, 'thread_comments_depth', '5', 'on'),
(72, 'page_comments', '0', 'on'),
(73, 'comments_per_page', '50', 'on'),
(74, 'default_comments_page', 'newest', 'on'),
(75, 'comment_order', 'asc', 'on'),
(76, 'sticky_posts', 'a:0:{}', 'on'),
(77, 'widget_categories', 'a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}', 'auto'),
(78, 'widget_text', 'a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}', 'auto'),
(79, 'widget_rss', 'a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}', 'auto'),
(80, 'uninstall_plugins', 'a:0:{}', 'off'),
(81, 'timezone_string', '', 'on'),
(82, 'page_for_posts', '0', 'on'),
(83, 'page_on_front', '63', 'on'),
(84, 'default_post_format', '0', 'on'),
(85, 'link_manager_enabled', '0', 'on'),
(86, 'finished_splitting_shared_terms', '1', 'on'),
(87, 'site_icon', '0', 'on'),
(88, 'medium_large_size_w', '768', 'on'),
(89, 'medium_large_size_h', '0', 'on'),
(90, 'wp_page_for_privacy_policy', '3', 'on'),
(91, 'show_comments_cookies_opt_in', '1', 'on'),
(92, 'admin_email_lifespan', '1778327783', 'on'),
(93, 'disallowed_keys', '', 'off'),
(94, 'comment_previously_approved', '1', 'on'),
(95, 'auto_plugin_theme_update_emails', 'a:0:{}', 'off'),
(96, 'auto_update_core_dev', 'enabled', 'on'),
(97, 'auto_update_core_minor', 'enabled', 'on'),
(98, 'auto_update_core_major', 'enabled', 'on'),
(99, 'wp_force_deactivated_plugins', 'a:0:{}', 'on'),
(100, 'wp_attachment_pages_enabled', '0', 'on'),
(101, 'initial_db_version', '60421', 'on'),
(102, 'wp_user_roles', 'a:5:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:61:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:34:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:10:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:5:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:2:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;}}}', 'on'),
(103, 'fresh_site', '0', 'off'),
(104, 'WPLANG', 'ru_RU', 'auto'),
(105, 'user_count', '1', 'off'),
(106, 'widget_block', 'a:6:{i:2;a:1:{s:7:\"content\";s:19:\"<!-- wp:search /-->\";}i:3;a:1:{s:7:\"content\";s:167:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Свежие записи</h2><!-- /wp:heading --><!-- wp:latest-posts /--></div><!-- /wp:group -->\";}i:4;a:1:{s:7:\"content\";s:247:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Свежие комментарии</h2><!-- /wp:heading --><!-- wp:latest-comments {\"displayAvatar\":false,\"displayDate\":false,\"displayExcerpt\":false} /--></div><!-- /wp:group -->\";}i:5;a:1:{s:7:\"content\";s:150:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Архивы</h2><!-- /wp:heading --><!-- wp:archives /--></div><!-- /wp:group -->\";}i:6;a:1:{s:7:\"content\";s:154:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Рубрики</h2><!-- /wp:heading --><!-- wp:categories /--></div><!-- /wp:group -->\";}s:12:\"_multiwidget\";i:1;}', 'auto'),
(107, 'sidebars_widgets', 'a:2:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}s:13:\"array_version\";i:3;}', 'auto'),
(108, 'widget_pages', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(109, 'widget_calendar', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(110, 'widget_archives', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(111, 'widget_media_audio', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(112, 'widget_media_image', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(113, 'widget_media_gallery', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(114, 'widget_media_video', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(115, 'widget_meta', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(116, 'widget_search', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(117, 'widget_recent-posts', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(118, 'widget_recent-comments', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(119, 'widget_tag_cloud', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(120, 'widget_nav_menu', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(121, 'widget_custom_html', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(122, '_transient_wp_core_block_css_files', 'a:2:{s:7:\"version\";s:5:\"6.8.3\";s:5:\"files\";a:536:{i:0;s:23:\"archives/editor-rtl.css\";i:1;s:27:\"archives/editor-rtl.min.css\";i:2;s:19:\"archives/editor.css\";i:3;s:23:\"archives/editor.min.css\";i:4;s:22:\"archives/style-rtl.css\";i:5;s:26:\"archives/style-rtl.min.css\";i:6;s:18:\"archives/style.css\";i:7;s:22:\"archives/style.min.css\";i:8;s:20:\"audio/editor-rtl.css\";i:9;s:24:\"audio/editor-rtl.min.css\";i:10;s:16:\"audio/editor.css\";i:11;s:20:\"audio/editor.min.css\";i:12;s:19:\"audio/style-rtl.css\";i:13;s:23:\"audio/style-rtl.min.css\";i:14;s:15:\"audio/style.css\";i:15;s:19:\"audio/style.min.css\";i:16;s:19:\"audio/theme-rtl.css\";i:17;s:23:\"audio/theme-rtl.min.css\";i:18;s:15:\"audio/theme.css\";i:19;s:19:\"audio/theme.min.css\";i:20;s:21:\"avatar/editor-rtl.css\";i:21;s:25:\"avatar/editor-rtl.min.css\";i:22;s:17:\"avatar/editor.css\";i:23;s:21:\"avatar/editor.min.css\";i:24;s:20:\"avatar/style-rtl.css\";i:25;s:24:\"avatar/style-rtl.min.css\";i:26;s:16:\"avatar/style.css\";i:27;s:20:\"avatar/style.min.css\";i:28;s:21:\"button/editor-rtl.css\";i:29;s:25:\"button/editor-rtl.min.css\";i:30;s:17:\"button/editor.css\";i:31;s:21:\"button/editor.min.css\";i:32;s:20:\"button/style-rtl.css\";i:33;s:24:\"button/style-rtl.min.css\";i:34;s:16:\"button/style.css\";i:35;s:20:\"button/style.min.css\";i:36;s:22:\"buttons/editor-rtl.css\";i:37;s:26:\"buttons/editor-rtl.min.css\";i:38;s:18:\"buttons/editor.css\";i:39;s:22:\"buttons/editor.min.css\";i:40;s:21:\"buttons/style-rtl.css\";i:41;s:25:\"buttons/style-rtl.min.css\";i:42;s:17:\"buttons/style.css\";i:43;s:21:\"buttons/style.min.css\";i:44;s:22:\"calendar/style-rtl.css\";i:45;s:26:\"calendar/style-rtl.min.css\";i:46;s:18:\"calendar/style.css\";i:47;s:22:\"calendar/style.min.css\";i:48;s:25:\"categories/editor-rtl.css\";i:49;s:29:\"categories/editor-rtl.min.css\";i:50;s:21:\"categories/editor.css\";i:51;s:25:\"categories/editor.min.css\";i:52;s:24:\"categories/style-rtl.css\";i:53;s:28:\"categories/style-rtl.min.css\";i:54;s:20:\"categories/style.css\";i:55;s:24:\"categories/style.min.css\";i:56;s:19:\"code/editor-rtl.css\";i:57;s:23:\"code/editor-rtl.min.css\";i:58;s:15:\"code/editor.css\";i:59;s:19:\"code/editor.min.css\";i:60;s:18:\"code/style-rtl.css\";i:61;s:22:\"code/style-rtl.min.css\";i:62;s:14:\"code/style.css\";i:63;s:18:\"code/style.min.css\";i:64;s:18:\"code/theme-rtl.css\";i:65;s:22:\"code/theme-rtl.min.css\";i:66;s:14:\"code/theme.css\";i:67;s:18:\"code/theme.min.css\";i:68;s:22:\"columns/editor-rtl.css\";i:69;s:26:\"columns/editor-rtl.min.css\";i:70;s:18:\"columns/editor.css\";i:71;s:22:\"columns/editor.min.css\";i:72;s:21:\"columns/style-rtl.css\";i:73;s:25:\"columns/style-rtl.min.css\";i:74;s:17:\"columns/style.css\";i:75;s:21:\"columns/style.min.css\";i:76;s:33:\"comment-author-name/style-rtl.css\";i:77;s:37:\"comment-author-name/style-rtl.min.css\";i:78;s:29:\"comment-author-name/style.css\";i:79;s:33:\"comment-author-name/style.min.css\";i:80;s:29:\"comment-content/style-rtl.css\";i:81;s:33:\"comment-content/style-rtl.min.css\";i:82;s:25:\"comment-content/style.css\";i:83;s:29:\"comment-content/style.min.css\";i:84;s:26:\"comment-date/style-rtl.css\";i:85;s:30:\"comment-date/style-rtl.min.css\";i:86;s:22:\"comment-date/style.css\";i:87;s:26:\"comment-date/style.min.css\";i:88;s:31:\"comment-edit-link/style-rtl.css\";i:89;s:35:\"comment-edit-link/style-rtl.min.css\";i:90;s:27:\"comment-edit-link/style.css\";i:91;s:31:\"comment-edit-link/style.min.css\";i:92;s:32:\"comment-reply-link/style-rtl.css\";i:93;s:36:\"comment-reply-link/style-rtl.min.css\";i:94;s:28:\"comment-reply-link/style.css\";i:95;s:32:\"comment-reply-link/style.min.css\";i:96;s:30:\"comment-template/style-rtl.css\";i:97;s:34:\"comment-template/style-rtl.min.css\";i:98;s:26:\"comment-template/style.css\";i:99;s:30:\"comment-template/style.min.css\";i:100;s:42:\"comments-pagination-numbers/editor-rtl.css\";i:101;s:46:\"comments-pagination-numbers/editor-rtl.min.css\";i:102;s:38:\"comments-pagination-numbers/editor.css\";i:103;s:42:\"comments-pagination-numbers/editor.min.css\";i:104;s:34:\"comments-pagination/editor-rtl.css\";i:105;s:38:\"comments-pagination/editor-rtl.min.css\";i:106;s:30:\"comments-pagination/editor.css\";i:107;s:34:\"comments-pagination/editor.min.css\";i:108;s:33:\"comments-pagination/style-rtl.css\";i:109;s:37:\"comments-pagination/style-rtl.min.css\";i:110;s:29:\"comments-pagination/style.css\";i:111;s:33:\"comments-pagination/style.min.css\";i:112;s:29:\"comments-title/editor-rtl.css\";i:113;s:33:\"comments-title/editor-rtl.min.css\";i:114;s:25:\"comments-title/editor.css\";i:115;s:29:\"comments-title/editor.min.css\";i:116;s:23:\"comments/editor-rtl.css\";i:117;s:27:\"comments/editor-rtl.min.css\";i:118;s:19:\"comments/editor.css\";i:119;s:23:\"comments/editor.min.css\";i:120;s:22:\"comments/style-rtl.css\";i:121;s:26:\"comments/style-rtl.min.css\";i:122;s:18:\"comments/style.css\";i:123;s:22:\"comments/style.min.css\";i:124;s:20:\"cover/editor-rtl.css\";i:125;s:24:\"cover/editor-rtl.min.css\";i:126;s:16:\"cover/editor.css\";i:127;s:20:\"cover/editor.min.css\";i:128;s:19:\"cover/style-rtl.css\";i:129;s:23:\"cover/style-rtl.min.css\";i:130;s:15:\"cover/style.css\";i:131;s:19:\"cover/style.min.css\";i:132;s:22:\"details/editor-rtl.css\";i:133;s:26:\"details/editor-rtl.min.css\";i:134;s:18:\"details/editor.css\";i:135;s:22:\"details/editor.min.css\";i:136;s:21:\"details/style-rtl.css\";i:137;s:25:\"details/style-rtl.min.css\";i:138;s:17:\"details/style.css\";i:139;s:21:\"details/style.min.css\";i:140;s:20:\"embed/editor-rtl.css\";i:141;s:24:\"embed/editor-rtl.min.css\";i:142;s:16:\"embed/editor.css\";i:143;s:20:\"embed/editor.min.css\";i:144;s:19:\"embed/style-rtl.css\";i:145;s:23:\"embed/style-rtl.min.css\";i:146;s:15:\"embed/style.css\";i:147;s:19:\"embed/style.min.css\";i:148;s:19:\"embed/theme-rtl.css\";i:149;s:23:\"embed/theme-rtl.min.css\";i:150;s:15:\"embed/theme.css\";i:151;s:19:\"embed/theme.min.css\";i:152;s:19:\"file/editor-rtl.css\";i:153;s:23:\"file/editor-rtl.min.css\";i:154;s:15:\"file/editor.css\";i:155;s:19:\"file/editor.min.css\";i:156;s:18:\"file/style-rtl.css\";i:157;s:22:\"file/style-rtl.min.css\";i:158;s:14:\"file/style.css\";i:159;s:18:\"file/style.min.css\";i:160;s:23:\"footnotes/style-rtl.css\";i:161;s:27:\"footnotes/style-rtl.min.css\";i:162;s:19:\"footnotes/style.css\";i:163;s:23:\"footnotes/style.min.css\";i:164;s:23:\"freeform/editor-rtl.css\";i:165;s:27:\"freeform/editor-rtl.min.css\";i:166;s:19:\"freeform/editor.css\";i:167;s:23:\"freeform/editor.min.css\";i:168;s:22:\"gallery/editor-rtl.css\";i:169;s:26:\"gallery/editor-rtl.min.css\";i:170;s:18:\"gallery/editor.css\";i:171;s:22:\"gallery/editor.min.css\";i:172;s:21:\"gallery/style-rtl.css\";i:173;s:25:\"gallery/style-rtl.min.css\";i:174;s:17:\"gallery/style.css\";i:175;s:21:\"gallery/style.min.css\";i:176;s:21:\"gallery/theme-rtl.css\";i:177;s:25:\"gallery/theme-rtl.min.css\";i:178;s:17:\"gallery/theme.css\";i:179;s:21:\"gallery/theme.min.css\";i:180;s:20:\"group/editor-rtl.css\";i:181;s:24:\"group/editor-rtl.min.css\";i:182;s:16:\"group/editor.css\";i:183;s:20:\"group/editor.min.css\";i:184;s:19:\"group/style-rtl.css\";i:185;s:23:\"group/style-rtl.min.css\";i:186;s:15:\"group/style.css\";i:187;s:19:\"group/style.min.css\";i:188;s:19:\"group/theme-rtl.css\";i:189;s:23:\"group/theme-rtl.min.css\";i:190;s:15:\"group/theme.css\";i:191;s:19:\"group/theme.min.css\";i:192;s:21:\"heading/style-rtl.css\";i:193;s:25:\"heading/style-rtl.min.css\";i:194;s:17:\"heading/style.css\";i:195;s:21:\"heading/style.min.css\";i:196;s:19:\"html/editor-rtl.css\";i:197;s:23:\"html/editor-rtl.min.css\";i:198;s:15:\"html/editor.css\";i:199;s:19:\"html/editor.min.css\";i:200;s:20:\"image/editor-rtl.css\";i:201;s:24:\"image/editor-rtl.min.css\";i:202;s:16:\"image/editor.css\";i:203;s:20:\"image/editor.min.css\";i:204;s:19:\"image/style-rtl.css\";i:205;s:23:\"image/style-rtl.min.css\";i:206;s:15:\"image/style.css\";i:207;s:19:\"image/style.min.css\";i:208;s:19:\"image/theme-rtl.css\";i:209;s:23:\"image/theme-rtl.min.css\";i:210;s:15:\"image/theme.css\";i:211;s:19:\"image/theme.min.css\";i:212;s:29:\"latest-comments/style-rtl.css\";i:213;s:33:\"latest-comments/style-rtl.min.css\";i:214;s:25:\"latest-comments/style.css\";i:215;s:29:\"latest-comments/style.min.css\";i:216;s:27:\"latest-posts/editor-rtl.css\";i:217;s:31:\"latest-posts/editor-rtl.min.css\";i:218;s:23:\"latest-posts/editor.css\";i:219;s:27:\"latest-posts/editor.min.css\";i:220;s:26:\"latest-posts/style-rtl.css\";i:221;s:30:\"latest-posts/style-rtl.min.css\";i:222;s:22:\"latest-posts/style.css\";i:223;s:26:\"latest-posts/style.min.css\";i:224;s:18:\"list/style-rtl.css\";i:225;s:22:\"list/style-rtl.min.css\";i:226;s:14:\"list/style.css\";i:227;s:18:\"list/style.min.css\";i:228;s:22:\"loginout/style-rtl.css\";i:229;s:26:\"loginout/style-rtl.min.css\";i:230;s:18:\"loginout/style.css\";i:231;s:22:\"loginout/style.min.css\";i:232;s:25:\"media-text/editor-rtl.css\";i:233;s:29:\"media-text/editor-rtl.min.css\";i:234;s:21:\"media-text/editor.css\";i:235;s:25:\"media-text/editor.min.css\";i:236;s:24:\"media-text/style-rtl.css\";i:237;s:28:\"media-text/style-rtl.min.css\";i:238;s:20:\"media-text/style.css\";i:239;s:24:\"media-text/style.min.css\";i:240;s:19:\"more/editor-rtl.css\";i:241;s:23:\"more/editor-rtl.min.css\";i:242;s:15:\"more/editor.css\";i:243;s:19:\"more/editor.min.css\";i:244;s:30:\"navigation-link/editor-rtl.css\";i:245;s:34:\"navigation-link/editor-rtl.min.css\";i:246;s:26:\"navigation-link/editor.css\";i:247;s:30:\"navigation-link/editor.min.css\";i:248;s:29:\"navigation-link/style-rtl.css\";i:249;s:33:\"navigation-link/style-rtl.min.css\";i:250;s:25:\"navigation-link/style.css\";i:251;s:29:\"navigation-link/style.min.css\";i:252;s:33:\"navigation-submenu/editor-rtl.css\";i:253;s:37:\"navigation-submenu/editor-rtl.min.css\";i:254;s:29:\"navigation-submenu/editor.css\";i:255;s:33:\"navigation-submenu/editor.min.css\";i:256;s:25:\"navigation/editor-rtl.css\";i:257;s:29:\"navigation/editor-rtl.min.css\";i:258;s:21:\"navigation/editor.css\";i:259;s:25:\"navigation/editor.min.css\";i:260;s:24:\"navigation/style-rtl.css\";i:261;s:28:\"navigation/style-rtl.min.css\";i:262;s:20:\"navigation/style.css\";i:263;s:24:\"navigation/style.min.css\";i:264;s:23:\"nextpage/editor-rtl.css\";i:265;s:27:\"nextpage/editor-rtl.min.css\";i:266;s:19:\"nextpage/editor.css\";i:267;s:23:\"nextpage/editor.min.css\";i:268;s:24:\"page-list/editor-rtl.css\";i:269;s:28:\"page-list/editor-rtl.min.css\";i:270;s:20:\"page-list/editor.css\";i:271;s:24:\"page-list/editor.min.css\";i:272;s:23:\"page-list/style-rtl.css\";i:273;s:27:\"page-list/style-rtl.min.css\";i:274;s:19:\"page-list/style.css\";i:275;s:23:\"page-list/style.min.css\";i:276;s:24:\"paragraph/editor-rtl.css\";i:277;s:28:\"paragraph/editor-rtl.min.css\";i:278;s:20:\"paragraph/editor.css\";i:279;s:24:\"paragraph/editor.min.css\";i:280;s:23:\"paragraph/style-rtl.css\";i:281;s:27:\"paragraph/style-rtl.min.css\";i:282;s:19:\"paragraph/style.css\";i:283;s:23:\"paragraph/style.min.css\";i:284;s:35:\"post-author-biography/style-rtl.css\";i:285;s:39:\"post-author-biography/style-rtl.min.css\";i:286;s:31:\"post-author-biography/style.css\";i:287;s:35:\"post-author-biography/style.min.css\";i:288;s:30:\"post-author-name/style-rtl.css\";i:289;s:34:\"post-author-name/style-rtl.min.css\";i:290;s:26:\"post-author-name/style.css\";i:291;s:30:\"post-author-name/style.min.css\";i:292;s:26:\"post-author/editor-rtl.css\";i:293;s:30:\"post-author/editor-rtl.min.css\";i:294;s:22:\"post-author/editor.css\";i:295;s:26:\"post-author/editor.min.css\";i:296;s:25:\"post-author/style-rtl.css\";i:297;s:29:\"post-author/style-rtl.min.css\";i:298;s:21:\"post-author/style.css\";i:299;s:25:\"post-author/style.min.css\";i:300;s:33:\"post-comments-form/editor-rtl.css\";i:301;s:37:\"post-comments-form/editor-rtl.min.css\";i:302;s:29:\"post-comments-form/editor.css\";i:303;s:33:\"post-comments-form/editor.min.css\";i:304;s:32:\"post-comments-form/style-rtl.css\";i:305;s:36:\"post-comments-form/style-rtl.min.css\";i:306;s:28:\"post-comments-form/style.css\";i:307;s:32:\"post-comments-form/style.min.css\";i:308;s:26:\"post-content/style-rtl.css\";i:309;s:30:\"post-content/style-rtl.min.css\";i:310;s:22:\"post-content/style.css\";i:311;s:26:\"post-content/style.min.css\";i:312;s:23:\"post-date/style-rtl.css\";i:313;s:27:\"post-date/style-rtl.min.css\";i:314;s:19:\"post-date/style.css\";i:315;s:23:\"post-date/style.min.css\";i:316;s:27:\"post-excerpt/editor-rtl.css\";i:317;s:31:\"post-excerpt/editor-rtl.min.css\";i:318;s:23:\"post-excerpt/editor.css\";i:319;s:27:\"post-excerpt/editor.min.css\";i:320;s:26:\"post-excerpt/style-rtl.css\";i:321;s:30:\"post-excerpt/style-rtl.min.css\";i:322;s:22:\"post-excerpt/style.css\";i:323;s:26:\"post-excerpt/style.min.css\";i:324;s:34:\"post-featured-image/editor-rtl.css\";i:325;s:38:\"post-featured-image/editor-rtl.min.css\";i:326;s:30:\"post-featured-image/editor.css\";i:327;s:34:\"post-featured-image/editor.min.css\";i:328;s:33:\"post-featured-image/style-rtl.css\";i:329;s:37:\"post-featured-image/style-rtl.min.css\";i:330;s:29:\"post-featured-image/style.css\";i:331;s:33:\"post-featured-image/style.min.css\";i:332;s:34:\"post-navigation-link/style-rtl.css\";i:333;s:38:\"post-navigation-link/style-rtl.min.css\";i:334;s:30:\"post-navigation-link/style.css\";i:335;s:34:\"post-navigation-link/style.min.css\";i:336;s:27:\"post-template/style-rtl.css\";i:337;s:31:\"post-template/style-rtl.min.css\";i:338;s:23:\"post-template/style.css\";i:339;s:27:\"post-template/style.min.css\";i:340;s:24:\"post-terms/style-rtl.css\";i:341;s:28:\"post-terms/style-rtl.min.css\";i:342;s:20:\"post-terms/style.css\";i:343;s:24:\"post-terms/style.min.css\";i:344;s:24:\"post-title/style-rtl.css\";i:345;s:28:\"post-title/style-rtl.min.css\";i:346;s:20:\"post-title/style.css\";i:347;s:24:\"post-title/style.min.css\";i:348;s:26:\"preformatted/style-rtl.css\";i:349;s:30:\"preformatted/style-rtl.min.css\";i:350;s:22:\"preformatted/style.css\";i:351;s:26:\"preformatted/style.min.css\";i:352;s:24:\"pullquote/editor-rtl.css\";i:353;s:28:\"pullquote/editor-rtl.min.css\";i:354;s:20:\"pullquote/editor.css\";i:355;s:24:\"pullquote/editor.min.css\";i:356;s:23:\"pullquote/style-rtl.css\";i:357;s:27:\"pullquote/style-rtl.min.css\";i:358;s:19:\"pullquote/style.css\";i:359;s:23:\"pullquote/style.min.css\";i:360;s:23:\"pullquote/theme-rtl.css\";i:361;s:27:\"pullquote/theme-rtl.min.css\";i:362;s:19:\"pullquote/theme.css\";i:363;s:23:\"pullquote/theme.min.css\";i:364;s:39:\"query-pagination-numbers/editor-rtl.css\";i:365;s:43:\"query-pagination-numbers/editor-rtl.min.css\";i:366;s:35:\"query-pagination-numbers/editor.css\";i:367;s:39:\"query-pagination-numbers/editor.min.css\";i:368;s:31:\"query-pagination/editor-rtl.css\";i:369;s:35:\"query-pagination/editor-rtl.min.css\";i:370;s:27:\"query-pagination/editor.css\";i:371;s:31:\"query-pagination/editor.min.css\";i:372;s:30:\"query-pagination/style-rtl.css\";i:373;s:34:\"query-pagination/style-rtl.min.css\";i:374;s:26:\"query-pagination/style.css\";i:375;s:30:\"query-pagination/style.min.css\";i:376;s:25:\"query-title/style-rtl.css\";i:377;s:29:\"query-title/style-rtl.min.css\";i:378;s:21:\"query-title/style.css\";i:379;s:25:\"query-title/style.min.css\";i:380;s:25:\"query-total/style-rtl.css\";i:381;s:29:\"query-total/style-rtl.min.css\";i:382;s:21:\"query-total/style.css\";i:383;s:25:\"query-total/style.min.css\";i:384;s:20:\"query/editor-rtl.css\";i:385;s:24:\"query/editor-rtl.min.css\";i:386;s:16:\"query/editor.css\";i:387;s:20:\"query/editor.min.css\";i:388;s:19:\"quote/style-rtl.css\";i:389;s:23:\"quote/style-rtl.min.css\";i:390;s:15:\"quote/style.css\";i:391;s:19:\"quote/style.min.css\";i:392;s:19:\"quote/theme-rtl.css\";i:393;s:23:\"quote/theme-rtl.min.css\";i:394;s:15:\"quote/theme.css\";i:395;s:19:\"quote/theme.min.css\";i:396;s:23:\"read-more/style-rtl.css\";i:397;s:27:\"read-more/style-rtl.min.css\";i:398;s:19:\"read-more/style.css\";i:399;s:23:\"read-more/style.min.css\";i:400;s:18:\"rss/editor-rtl.css\";i:401;s:22:\"rss/editor-rtl.min.css\";i:402;s:14:\"rss/editor.css\";i:403;s:18:\"rss/editor.min.css\";i:404;s:17:\"rss/style-rtl.css\";i:405;s:21:\"rss/style-rtl.min.css\";i:406;s:13:\"rss/style.css\";i:407;s:17:\"rss/style.min.css\";i:408;s:21:\"search/editor-rtl.css\";i:409;s:25:\"search/editor-rtl.min.css\";i:410;s:17:\"search/editor.css\";i:411;s:21:\"search/editor.min.css\";i:412;s:20:\"search/style-rtl.css\";i:413;s:24:\"search/style-rtl.min.css\";i:414;s:16:\"search/style.css\";i:415;s:20:\"search/style.min.css\";i:416;s:20:\"search/theme-rtl.css\";i:417;s:24:\"search/theme-rtl.min.css\";i:418;s:16:\"search/theme.css\";i:419;s:20:\"search/theme.min.css\";i:420;s:24:\"separator/editor-rtl.css\";i:421;s:28:\"separator/editor-rtl.min.css\";i:422;s:20:\"separator/editor.css\";i:423;s:24:\"separator/editor.min.css\";i:424;s:23:\"separator/style-rtl.css\";i:425;s:27:\"separator/style-rtl.min.css\";i:426;s:19:\"separator/style.css\";i:427;s:23:\"separator/style.min.css\";i:428;s:23:\"separator/theme-rtl.css\";i:429;s:27:\"separator/theme-rtl.min.css\";i:430;s:19:\"separator/theme.css\";i:431;s:23:\"separator/theme.min.css\";i:432;s:24:\"shortcode/editor-rtl.css\";i:433;s:28:\"shortcode/editor-rtl.min.css\";i:434;s:20:\"shortcode/editor.css\";i:435;s:24:\"shortcode/editor.min.css\";i:436;s:24:\"site-logo/editor-rtl.css\";i:437;s:28:\"site-logo/editor-rtl.min.css\";i:438;s:20:\"site-logo/editor.css\";i:439;s:24:\"site-logo/editor.min.css\";i:440;s:23:\"site-logo/style-rtl.css\";i:441;s:27:\"site-logo/style-rtl.min.css\";i:442;s:19:\"site-logo/style.css\";i:443;s:23:\"site-logo/style.min.css\";i:444;s:27:\"site-tagline/editor-rtl.css\";i:445;s:31:\"site-tagline/editor-rtl.min.css\";i:446;s:23:\"site-tagline/editor.css\";i:447;s:27:\"site-tagline/editor.min.css\";i:448;s:26:\"site-tagline/style-rtl.css\";i:449;s:30:\"site-tagline/style-rtl.min.css\";i:450;s:22:\"site-tagline/style.css\";i:451;s:26:\"site-tagline/style.min.css\";i:452;s:25:\"site-title/editor-rtl.css\";i:453;s:29:\"site-title/editor-rtl.min.css\";i:454;s:21:\"site-title/editor.css\";i:455;s:25:\"site-title/editor.min.css\";i:456;s:24:\"site-title/style-rtl.css\";i:457;s:28:\"site-title/style-rtl.min.css\";i:458;s:20:\"site-title/style.css\";i:459;s:24:\"site-title/style.min.css\";i:460;s:26:\"social-link/editor-rtl.css\";i:461;s:30:\"social-link/editor-rtl.min.css\";i:462;s:22:\"social-link/editor.css\";i:463;s:26:\"social-link/editor.min.css\";i:464;s:27:\"social-links/editor-rtl.css\";i:465;s:31:\"social-links/editor-rtl.min.css\";i:466;s:23:\"social-links/editor.css\";i:467;s:27:\"social-links/editor.min.css\";i:468;s:26:\"social-links/style-rtl.css\";i:469;s:30:\"social-links/style-rtl.min.css\";i:470;s:22:\"social-links/style.css\";i:471;s:26:\"social-links/style.min.css\";i:472;s:21:\"spacer/editor-rtl.css\";i:473;s:25:\"spacer/editor-rtl.min.css\";i:474;s:17:\"spacer/editor.css\";i:475;s:21:\"spacer/editor.min.css\";i:476;s:20:\"spacer/style-rtl.css\";i:477;s:24:\"spacer/style-rtl.min.css\";i:478;s:16:\"spacer/style.css\";i:479;s:20:\"spacer/style.min.css\";i:480;s:20:\"table/editor-rtl.css\";i:481;s:24:\"table/editor-rtl.min.css\";i:482;s:16:\"table/editor.css\";i:483;s:20:\"table/editor.min.css\";i:484;s:19:\"table/style-rtl.css\";i:485;s:23:\"table/style-rtl.min.css\";i:486;s:15:\"table/style.css\";i:487;s:19:\"table/style.min.css\";i:488;s:19:\"table/theme-rtl.css\";i:489;s:23:\"table/theme-rtl.min.css\";i:490;s:15:\"table/theme.css\";i:491;s:19:\"table/theme.min.css\";i:492;s:24:\"tag-cloud/editor-rtl.css\";i:493;s:28:\"tag-cloud/editor-rtl.min.css\";i:494;s:20:\"tag-cloud/editor.css\";i:495;s:24:\"tag-cloud/editor.min.css\";i:496;s:23:\"tag-cloud/style-rtl.css\";i:497;s:27:\"tag-cloud/style-rtl.min.css\";i:498;s:19:\"tag-cloud/style.css\";i:499;s:23:\"tag-cloud/style.min.css\";i:500;s:28:\"template-part/editor-rtl.css\";i:501;s:32:\"template-part/editor-rtl.min.css\";i:502;s:24:\"template-part/editor.css\";i:503;s:28:\"template-part/editor.min.css\";i:504;s:27:\"template-part/theme-rtl.css\";i:505;s:31:\"template-part/theme-rtl.min.css\";i:506;s:23:\"template-part/theme.css\";i:507;s:27:\"template-part/theme.min.css\";i:508;s:30:\"term-description/style-rtl.css\";i:509;s:34:\"term-description/style-rtl.min.css\";i:510;s:26:\"term-description/style.css\";i:511;s:30:\"term-description/style.min.css\";i:512;s:27:\"text-columns/editor-rtl.css\";i:513;s:31:\"text-columns/editor-rtl.min.css\";i:514;s:23:\"text-columns/editor.css\";i:515;s:27:\"text-columns/editor.min.css\";i:516;s:26:\"text-columns/style-rtl.css\";i:517;s:30:\"text-columns/style-rtl.min.css\";i:518;s:22:\"text-columns/style.css\";i:519;s:26:\"text-columns/style.min.css\";i:520;s:19:\"verse/style-rtl.css\";i:521;s:23:\"verse/style-rtl.min.css\";i:522;s:15:\"verse/style.css\";i:523;s:19:\"verse/style.min.css\";i:524;s:20:\"video/editor-rtl.css\";i:525;s:24:\"video/editor-rtl.min.css\";i:526;s:16:\"video/editor.css\";i:527;s:20:\"video/editor.min.css\";i:528;s:19:\"video/style-rtl.css\";i:529;s:23:\"video/style-rtl.min.css\";i:530;s:15:\"video/style.css\";i:531;s:19:\"video/style.min.css\";i:532;s:19:\"video/theme-rtl.css\";i:533;s:23:\"video/theme-rtl.min.css\";i:534;s:15:\"video/theme.css\";i:535;s:19:\"video/theme.min.css\";}}', 'on'),
(126, 'recovery_keys', 'a:0:{}', 'off'),
(127, 'theme_mods_twentytwentyfive', 'a:2:{s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1762777324;s:4:\"data\";a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:9:\"sidebar-2\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}}}}', 'off'),
(128, '_transient_wp_styles_for_blocks', 'a:2:{s:4:\"hash\";s:32:\"51f8dea4f4877fe75c988afe6e3de69d\";s:6:\"blocks\";a:5:{s:11:\"core/button\";s:0:\"\";s:14:\"core/site-logo\";s:0:\"\";s:18:\"core/post-template\";s:0:\"\";s:12:\"core/columns\";s:0:\"\";s:14:\"core/pullquote\";s:69:\":root :where(.wp-block-pullquote){font-size: 1.5em;line-height: 1.6;}\";}}', 'on'),
(141, 'can_compress_scripts', '0', 'on'),
(156, 'finished_updating_comment_type', '1', 'auto'),
(157, 'current_theme', 'narcology', 'auto'),
(158, 'theme_mods_narcology', 'a:3:{i:0;b:0;s:18:\"nav_menu_locations\";a:5:{s:11:\"header_menu\";i:5;s:11:\"middle_menu\";i:6;s:7:\"primary\";i:0;s:11:\"footer_menu\";i:7;s:15:\"footer_low_menu\";i:8;}s:18:\"custom_css_post_id\";i:-1;}', 'on'),
(159, 'theme_switched', '', 'auto'),
(168, 'new_admin_email', 'igor050406@mail.ru', 'auto'),
(237, 'nav_menu_options', 'a:2:{i:0;b:0;s:8:\"auto_add\";a:0:{}}', 'off'),
(240, 'recovery_mode_email_last_sent', '1762854929', 'auto'),
(244, 'category_children', 'a:0:{}', 'auto'),
(263, '_transient_health-check-site-status-result', '{\"good\":\"13\",\"recommended\":\"6\",\"critical\":\"0\"}', 'on'),
(342, '_site_transient_wp_plugin_dependencies_plugin_data', 'a:0:{}', 'off'),
(343, 'recently_activated', 'a:1:{s:25:\"carousel-block/plugin.php\";i:1762964098;}', 'off'),
(439, 'nonce_key', '{_f^MrS&l0l?Km>A&~JQp=qi~P-#MR]YD~}-|6;bLD^k@h%d8Iy_oQaq2+kz(uwh', 'off'),
(440, 'nonce_salt', 'G_3mC0kIGV{NzgL%6@3yh?cT?//_UoA=:c.,j!GuP)2.]ir:&-,U<xPpP.-@hr}m', 'off'),
(464, 'auth_key', 'INHg!ym47]]&8~@l*98hlj<jV3^3+MZ!Lw#wmKXLjdd3lg b qXF/:#l->dnk!?@', 'off'),
(465, 'auth_salt', '<~>H9-.@)KwHh:+N;6^lzHrqj/cR^$9A+7+>S} kE{~(`MMOe?kIL6_#VV}=#Op}', 'off'),
(466, 'logged_in_key', 'luw.f1k36xc0>{|g+K4_cJFm@O,d#G2>~O{5sfwvjsT[Xu7ZhllprcEI.l|/z en', 'off'),
(467, 'logged_in_salt', 'bEza{]Wy:-Cm;q_ftY{p|7JmtHu]UuEIE6,Cr:?C]zVtU)(@Kk`A9sALwY.KkG&u', 'off'),
(468, '_site_transient_timeout_php_check_986ab27a5c44eb5941b7e3b238532f66', '1763820444', 'off'),
(469, '_site_transient_php_check_986ab27a5c44eb5941b7e3b238532f66', 'a:5:{s:19:\"recommended_version\";s:3:\"8.3\";s:15:\"minimum_version\";s:6:\"7.2.24\";s:12:\"is_supported\";b:0;s:9:\"is_secure\";b:1;s:13:\"is_acceptable\";b:1;}', 'off'),
(578, '_site_transient_timeout_theme_roots', '1763432645', 'off'),
(579, '_site_transient_theme_roots', 'a:1:{s:9:\"narcology\";s:7:\"/themes\";}', 'off'),
(581, '_site_transient_update_core', 'O:8:\"stdClass\":4:{s:7:\"updates\";a:1:{i:0;O:8:\"stdClass\":10:{s:8:\"response\";s:6:\"latest\";s:8:\"download\";s:59:\"https://downloads.wordpress.org/release/wordpress-6.8.3.zip\";s:6:\"locale\";s:5:\"ru_RU\";s:8:\"packages\";O:8:\"stdClass\":5:{s:4:\"full\";s:59:\"https://downloads.wordpress.org/release/wordpress-6.8.3.zip\";s:10:\"no_content\";s:70:\"https://downloads.wordpress.org/release/wordpress-6.8.3-no-content.zip\";s:11:\"new_bundled\";s:71:\"https://downloads.wordpress.org/release/wordpress-6.8.3-new-bundled.zip\";s:7:\"partial\";s:0:\"\";s:8:\"rollback\";s:0:\"\";}s:7:\"current\";s:5:\"6.8.3\";s:7:\"version\";s:5:\"6.8.3\";s:11:\"php_version\";s:6:\"7.2.24\";s:13:\"mysql_version\";s:5:\"5.5.5\";s:11:\"new_bundled\";s:3:\"6.7\";s:15:\"partial_version\";s:0:\"\";}}s:12:\"last_checked\";i:1763430849;s:15:\"version_checked\";s:5:\"6.8.3\";s:12:\"translations\";a:1:{i:0;a:7:{s:4:\"type\";s:4:\"core\";s:4:\"slug\";s:7:\"default\";s:8:\"language\";s:5:\"ru_RU\";s:7:\"version\";s:5:\"6.8.3\";s:7:\"updated\";s:19:\"2025-11-12 11:14:51\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/6.8.3/ru_RU.zip\";s:10:\"autoupdate\";b:1;}}}', 'off'),
(582, '_site_transient_update_themes', 'O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1763430850;s:7:\"checked\";a:1:{s:9:\"narcology\";s:5:\"1.0.0\";}s:8:\"response\";a:0:{}s:9:\"no_update\";a:0:{}s:12:\"translations\";a:0:{}}', 'off'),
(583, '_site_transient_update_plugins', 'O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1763430851;s:8:\"response\";a:1:{s:19:\"akismet/akismet.php\";O:8:\"stdClass\":13:{s:2:\"id\";s:21:\"w.org/plugins/akismet\";s:4:\"slug\";s:7:\"akismet\";s:6:\"plugin\";s:19:\"akismet/akismet.php\";s:11:\"new_version\";s:3:\"5.6\";s:3:\"url\";s:38:\"https://wordpress.org/plugins/akismet/\";s:7:\"package\";s:54:\"https://downloads.wordpress.org/plugin/akismet.5.6.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:60:\"https://ps.w.org/akismet/assets/icon-256x256.png?rev=2818463\";s:2:\"1x\";s:60:\"https://ps.w.org/akismet/assets/icon-128x128.png?rev=2818463\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:63:\"https://ps.w.org/akismet/assets/banner-1544x500.png?rev=2900731\";s:2:\"1x\";s:62:\"https://ps.w.org/akismet/assets/banner-772x250.png?rev=2900731\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"5.8\";s:6:\"tested\";s:3:\"6.9\";s:12:\"requires_php\";s:3:\"7.2\";s:16:\"requires_plugins\";a:0:{}}}s:12:\"translations\";a:1:{i:0;a:7:{s:4:\"type\";s:6:\"plugin\";s:4:\"slug\";s:11:\"hello-dolly\";s:8:\"language\";s:5:\"ru_RU\";s:7:\"version\";s:5:\"1.7.2\";s:7:\"updated\";s:19:\"2018-06-04 21:57:16\";s:7:\"package\";s:78:\"https://downloads.wordpress.org/translation/plugin/hello-dolly/1.7.2/ru_RU.zip\";s:10:\"autoupdate\";b:1;}}s:9:\"no_update\";a:1:{s:9:\"hello.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:25:\"w.org/plugins/hello-dolly\";s:4:\"slug\";s:11:\"hello-dolly\";s:6:\"plugin\";s:9:\"hello.php\";s:11:\"new_version\";s:5:\"1.7.2\";s:3:\"url\";s:42:\"https://wordpress.org/plugins/hello-dolly/\";s:7:\"package\";s:60:\"https://downloads.wordpress.org/plugin/hello-dolly.1.7.2.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:64:\"https://ps.w.org/hello-dolly/assets/icon-256x256.jpg?rev=2052855\";s:2:\"1x\";s:64:\"https://ps.w.org/hello-dolly/assets/icon-128x128.jpg?rev=2052855\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:67:\"https://ps.w.org/hello-dolly/assets/banner-1544x500.jpg?rev=2645582\";s:2:\"1x\";s:66:\"https://ps.w.org/hello-dolly/assets/banner-772x250.jpg?rev=2052855\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"4.6\";}}s:7:\"checked\";a:2:{s:19:\"akismet/akismet.php\";s:3:\"5.5\";s:9:\"hello.php\";s:5:\"1.7.2\";}}', 'off');
INSERT INTO `wp_options` (`option_id`, `option_name`, `option_value`, `autoload`) VALUES
(584, '_site_transient_timeout_wp_theme_files_patterns-a4dda7d9c00cef024bb743a8be94c820', '1763432655', 'off'),
(585, '_site_transient_wp_theme_files_patterns-a4dda7d9c00cef024bb743a8be94c820', 'a:2:{s:7:\"version\";s:5:\"1.0.0\";s:8:\"patterns\";a:0:{}}', 'off');

-- --------------------------------------------------------

--
-- Структура таблицы `wp_postmeta`
--

CREATE TABLE `wp_postmeta` (
  `meta_id` bigint(20) UNSIGNED NOT NULL,
  `post_id` bigint(20) UNSIGNED NOT NULL DEFAULT '0',
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Дамп данных таблицы `wp_postmeta`
--

INSERT INTO `wp_postmeta` (`meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(1, 2, '_wp_page_template', 'default'),
(2, 3, '_wp_page_template', 'default'),
(3, 2, '_edit_lock', '1762857619:1'),
(4, 7, '_edit_lock', '1762854414:1'),
(6, 8, '_customize_changeset_uuid', '5d30a93a-b408-47d0-a39f-becf123fc867'),
(8, 9, '_customize_changeset_uuid', '5d30a93a-b408-47d0-a39f-becf123fc867'),
(10, 10, '_customize_changeset_uuid', '5d30a93a-b408-47d0-a39f-becf123fc867'),
(12, 11, '_customize_changeset_uuid', '5d30a93a-b408-47d0-a39f-becf123fc867'),
(45, 7, '_wp_trash_meta_status', 'publish'),
(46, 7, '_wp_trash_meta_time', '1762854427'),
(48, 20, '_customize_changeset_uuid', '4e3522a2-5fc8-4496-a1ab-d6055c5211f2'),
(50, 21, '_customize_changeset_uuid', '4e3522a2-5fc8-4496-a1ab-d6055c5211f2'),
(52, 22, '_customize_changeset_uuid', '4e3522a2-5fc8-4496-a1ab-d6055c5211f2'),
(54, 23, '_customize_changeset_uuid', '4e3522a2-5fc8-4496-a1ab-d6055c5211f2'),
(56, 24, '_customize_changeset_uuid', '4e3522a2-5fc8-4496-a1ab-d6055c5211f2'),
(97, 25, '_wp_trash_meta_status', 'publish'),
(98, 25, '_wp_trash_meta_time', '1762854538'),
(99, 36, '_wp_trash_meta_status', 'publish'),
(100, 36, '_wp_trash_meta_time', '1762854563'),
(102, 37, '_customize_changeset_uuid', '92b11640-8cd4-4837-8576-d13bc3eb1ccf'),
(103, 38, '_edit_lock', '1762855504:1'),
(105, 39, '_customize_changeset_uuid', '92b11640-8cd4-4837-8576-d13bc3eb1ccf'),
(107, 40, '_customize_changeset_uuid', '92b11640-8cd4-4837-8576-d13bc3eb1ccf'),
(109, 41, '_customize_changeset_uuid', '92b11640-8cd4-4837-8576-d13bc3eb1ccf'),
(111, 42, '_customize_changeset_uuid', '92b11640-8cd4-4837-8576-d13bc3eb1ccf'),
(113, 43, '_customize_changeset_uuid', '92b11640-8cd4-4837-8576-d13bc3eb1ccf'),
(115, 44, '_customize_changeset_uuid', '92b11640-8cd4-4837-8576-d13bc3eb1ccf'),
(117, 45, '_customize_changeset_uuid', '92b11640-8cd4-4837-8576-d13bc3eb1ccf'),
(182, 38, '_wp_trash_meta_status', 'publish'),
(183, 38, '_wp_trash_meta_time', '1762855504'),
(184, 62, '_edit_lock', '1762857859:1'),
(185, 63, '_edit_lock', '1763430987:1'),
(186, 64, '_edit_lock', '1762859721:1'),
(187, 63, '_wp_page_template', ''),
(189, 66, '_customize_changeset_uuid', 'edd5490f-c947-4fdc-99e3-2e5999ae8b7a'),
(222, 67, '_wp_trash_meta_status', 'publish'),
(223, 67, '_wp_trash_meta_time', '1762866143'),
(225, 74, '_menu_item_type', 'custom'),
(226, 74, '_menu_item_menu_item_parent', '0'),
(227, 74, '_menu_item_object_id', '74'),
(228, 74, '_menu_item_object', 'custom'),
(229, 74, '_menu_item_target', ''),
(230, 74, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(231, 74, '_menu_item_xfn', ''),
(232, 74, '_menu_item_url', '#'),
(234, 75, '_menu_item_type', 'custom'),
(235, 75, '_menu_item_menu_item_parent', '0'),
(236, 75, '_menu_item_object_id', '75'),
(237, 75, '_menu_item_object', 'custom'),
(238, 75, '_menu_item_target', ''),
(239, 75, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(240, 75, '_menu_item_xfn', ''),
(241, 75, '_menu_item_url', '#'),
(243, 76, '_menu_item_type', 'custom'),
(244, 76, '_menu_item_menu_item_parent', '0'),
(245, 76, '_menu_item_object_id', '76'),
(246, 76, '_menu_item_object', 'custom'),
(247, 76, '_menu_item_target', ''),
(248, 76, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(249, 76, '_menu_item_xfn', ''),
(250, 76, '_menu_item_url', '#'),
(252, 77, '_menu_item_type', 'custom'),
(253, 77, '_menu_item_menu_item_parent', '0'),
(254, 77, '_menu_item_object_id', '77'),
(255, 77, '_menu_item_object', 'custom'),
(256, 77, '_menu_item_target', ''),
(257, 77, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(258, 77, '_menu_item_xfn', ''),
(259, 77, '_menu_item_url', '#'),
(261, 78, '_menu_item_type', 'custom'),
(262, 78, '_menu_item_menu_item_parent', '0'),
(263, 78, '_menu_item_object_id', '78'),
(264, 78, '_menu_item_object', 'custom'),
(265, 78, '_menu_item_target', ''),
(266, 78, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(267, 78, '_menu_item_xfn', ''),
(268, 78, '_menu_item_url', '#'),
(270, 79, '_menu_item_type', 'custom'),
(271, 79, '_menu_item_menu_item_parent', '0'),
(272, 79, '_menu_item_object_id', '79'),
(273, 79, '_menu_item_object', 'custom'),
(274, 79, '_menu_item_target', ''),
(275, 79, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(276, 79, '_menu_item_xfn', ''),
(277, 79, '_menu_item_url', '#'),
(279, 80, '_menu_item_type', 'custom'),
(280, 80, '_menu_item_menu_item_parent', '0'),
(281, 80, '_menu_item_object_id', '80'),
(282, 80, '_menu_item_object', 'custom'),
(283, 80, '_menu_item_target', ''),
(284, 80, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(285, 80, '_menu_item_xfn', ''),
(286, 80, '_menu_item_url', '#'),
(288, 81, '_menu_item_type', 'custom'),
(289, 81, '_menu_item_menu_item_parent', '0'),
(290, 81, '_menu_item_object_id', '81'),
(291, 81, '_menu_item_object', 'custom'),
(292, 81, '_menu_item_target', ''),
(293, 81, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(294, 81, '_menu_item_xfn', ''),
(295, 81, '_menu_item_url', '#'),
(297, 82, '_menu_item_type', 'custom'),
(298, 82, '_menu_item_menu_item_parent', '0'),
(299, 82, '_menu_item_object_id', '82'),
(300, 82, '_menu_item_object', 'custom'),
(301, 82, '_menu_item_target', ''),
(302, 82, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(303, 82, '_menu_item_xfn', ''),
(304, 82, '_menu_item_url', '#'),
(305, 82, '_menu_item_orphaned', '1762881381'),
(306, 83, '_menu_item_type', 'custom'),
(307, 83, '_menu_item_menu_item_parent', '0'),
(308, 83, '_menu_item_object_id', '83'),
(309, 83, '_menu_item_object', 'custom'),
(310, 83, '_menu_item_target', ''),
(311, 83, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(312, 83, '_menu_item_xfn', ''),
(313, 83, '_menu_item_url', '#'),
(315, 84, '_menu_item_type', 'custom'),
(316, 84, '_menu_item_menu_item_parent', '0'),
(317, 84, '_menu_item_object_id', '84'),
(318, 84, '_menu_item_object', 'custom'),
(319, 84, '_menu_item_target', ''),
(320, 84, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(321, 84, '_menu_item_xfn', ''),
(322, 84, '_menu_item_url', '#'),
(324, 85, '_menu_item_type', 'custom'),
(325, 85, '_menu_item_menu_item_parent', '0'),
(326, 85, '_menu_item_object_id', '85'),
(327, 85, '_menu_item_object', 'custom'),
(328, 85, '_menu_item_target', ''),
(329, 85, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(330, 85, '_menu_item_xfn', ''),
(331, 85, '_menu_item_url', '#'),
(333, 86, '_menu_item_type', 'custom'),
(334, 86, '_menu_item_menu_item_parent', '0'),
(335, 86, '_menu_item_object_id', '86'),
(336, 86, '_menu_item_object', 'custom'),
(337, 86, '_menu_item_target', ''),
(338, 86, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(339, 86, '_menu_item_xfn', ''),
(340, 86, '_menu_item_url', '#'),
(342, 87, '_menu_item_type', 'custom'),
(343, 87, '_menu_item_menu_item_parent', '0'),
(344, 87, '_menu_item_object_id', '87'),
(345, 87, '_menu_item_object', 'custom'),
(346, 87, '_menu_item_target', ''),
(347, 87, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(348, 87, '_menu_item_xfn', ''),
(349, 87, '_menu_item_url', '#'),
(351, 88, '_menu_item_type', 'custom'),
(352, 88, '_menu_item_menu_item_parent', '0'),
(353, 88, '_menu_item_object_id', '88'),
(354, 88, '_menu_item_object', 'custom'),
(355, 88, '_menu_item_target', ''),
(356, 88, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(357, 88, '_menu_item_xfn', ''),
(358, 88, '_menu_item_url', '#'),
(360, 89, '_menu_item_type', 'custom'),
(361, 89, '_menu_item_menu_item_parent', '0'),
(362, 89, '_menu_item_object_id', '89'),
(363, 89, '_menu_item_object', 'custom'),
(364, 89, '_menu_item_target', ''),
(365, 89, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(366, 89, '_menu_item_xfn', ''),
(367, 89, '_menu_item_url', '#'),
(369, 90, '_menu_item_type', 'custom'),
(370, 90, '_menu_item_menu_item_parent', '0'),
(371, 90, '_menu_item_object_id', '90'),
(372, 90, '_menu_item_object', 'custom'),
(373, 90, '_menu_item_target', ''),
(374, 90, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(375, 90, '_menu_item_xfn', ''),
(376, 90, '_menu_item_url', '#'),
(378, 91, '_menu_item_type', 'custom'),
(379, 91, '_menu_item_menu_item_parent', '0'),
(380, 91, '_menu_item_object_id', '91'),
(381, 91, '_menu_item_object', 'custom'),
(382, 91, '_menu_item_target', ''),
(383, 91, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(384, 91, '_menu_item_xfn', ''),
(385, 91, '_menu_item_url', '#'),
(387, 92, '_menu_item_type', 'custom'),
(388, 92, '_menu_item_menu_item_parent', '0'),
(389, 92, '_menu_item_object_id', '92'),
(390, 92, '_menu_item_object', 'custom'),
(391, 92, '_menu_item_target', ''),
(392, 92, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(393, 92, '_menu_item_xfn', ''),
(394, 92, '_menu_item_url', '#'),
(396, 93, '_menu_item_type', 'custom'),
(397, 93, '_menu_item_menu_item_parent', '0'),
(398, 93, '_menu_item_object_id', '93'),
(399, 93, '_menu_item_object', 'custom'),
(400, 93, '_menu_item_target', ''),
(401, 93, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(402, 93, '_menu_item_xfn', ''),
(403, 93, '_menu_item_url', '#'),
(405, 94, '_menu_item_type', 'custom'),
(406, 94, '_menu_item_menu_item_parent', '0'),
(407, 94, '_menu_item_object_id', '94'),
(408, 94, '_menu_item_object', 'custom'),
(409, 94, '_menu_item_target', ''),
(410, 94, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(411, 94, '_menu_item_xfn', ''),
(412, 94, '_menu_item_url', '#'),
(414, 95, '_menu_item_type', 'custom'),
(415, 95, '_menu_item_menu_item_parent', '0'),
(416, 95, '_menu_item_object_id', '95'),
(417, 95, '_menu_item_object', 'custom'),
(418, 95, '_menu_item_target', ''),
(419, 95, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(420, 95, '_menu_item_xfn', ''),
(421, 95, '_menu_item_url', '#'),
(423, 43, '_wp_trash_meta_status', 'publish'),
(424, 43, '_wp_trash_meta_time', '1762881917'),
(425, 43, '_wp_desired_post_slug', 'faq'),
(426, 20, '_wp_trash_meta_status', 'publish'),
(427, 20, '_wp_trash_meta_time', '1762881917'),
(428, 20, '_wp_desired_post_slug', '%d0%b0%d0%bb%d0%ba%d0%be%d0%b3%d0%be%d0%bb%d0%b8%d0%b7%d0%bc'),
(429, 41, '_wp_trash_meta_status', 'publish'),
(430, 41, '_wp_trash_meta_time', '1762881917'),
(431, 41, '_wp_desired_post_slug', '%d0%b2%d1%8b-%d0%bc%d0%be%d0%b6%d0%b5%d1%82%d0%b5-%d0%b2%d1%8b%d0%b7%d0%b2%d0%b0%d1%82%d1%8c-%d0%bc%d0%be%d0%b1%d0%b8%d0%bb%d1%8c%d0%bd%d1%8b%d0%b5-%d0%b1%d1%80%d0%b8%d0%b3%d0%b0%d0%b4%d1%8b-%d0%b2'),
(432, 66, '_wp_trash_meta_status', 'publish'),
(433, 66, '_wp_trash_meta_time', '1762881917'),
(434, 66, '_wp_desired_post_slug', '%d0%b2%d1%8b%d0%b7%d0%be%d0%b2-%d0%bd%d0%b0%d1%80%d0%ba%d0%be%d0%bb%d0%be%d0%b3%d0%b0-%d0%bd%d0%b0-%d0%b4%d0%be%d0%bc'),
(435, 40, '_wp_trash_meta_status', 'publish'),
(436, 40, '_wp_trash_meta_time', '1762881917'),
(437, 40, '_wp_desired_post_slug', '%d0%ba%d0%b0%d1%80%d1%82%d0%b0-%d1%81%d0%b0%d0%b9%d1%82%d0%b0'),
(438, 45, '_wp_trash_meta_status', 'publish'),
(439, 45, '_wp_trash_meta_time', '1762881917'),
(440, 45, '_wp_desired_post_slug', '%d0%ba%d0%be%d0%bd%d1%81%d1%83%d0%bb%d1%8c%d1%82%d0%b0%d1%86%d0%b8%d1%8f-%d0%bd%d0%b0%d1%80%d0%ba%d0%be%d0%bb%d0%be%d0%b3%d0%b0'),
(441, 11, '_wp_trash_meta_status', 'publish'),
(442, 11, '_wp_trash_meta_time', '1762881917'),
(443, 11, '_wp_desired_post_slug', '%d0%ba%d0%be%d0%bd%d1%82%d0%b0%d0%ba%d1%82%d1%8b'),
(444, 21, '_wp_trash_meta_status', 'publish'),
(445, 21, '_wp_trash_meta_time', '1762881917'),
(446, 21, '_wp_desired_post_slug', '%d0%bd%d0%b0%d1%80%d0%ba%d0%be%d0%bc%d0%b0%d0%bd%d0%b8%d1%8f'),
(447, 9, '_wp_trash_meta_status', 'publish'),
(448, 9, '_wp_trash_meta_time', '1762881917'),
(449, 9, '_wp_desired_post_slug', '%d0%be-%d0%ba%d0%bb%d0%b8%d0%bd%d0%b8%d0%ba%d0%b5'),
(450, 39, '_wp_trash_meta_status', 'publish'),
(451, 39, '_wp_trash_meta_time', '1762881917'),
(452, 39, '_wp_desired_post_slug', '%d0%bf%d0%be%d0%bb%d0%b8%d1%82%d0%b8%d0%ba%d0%b0-%d0%ba%d0%be%d0%bd%d1%84%d0%b8%d0%b4%d0%b5%d0%bd%d1%86%d0%b8%d0%b0%d0%bb%d1%8c%d0%bd%d0%be%d1%81%d1%82%d0%b8'),
(453, 37, '_wp_trash_meta_status', 'publish'),
(454, 37, '_wp_trash_meta_time', '1762881917'),
(455, 37, '_wp_desired_post_slug', '%d0%bf%d0%be%d0%bb%d1%8c%d0%b7%d0%be%d0%b2%d0%b0%d1%82%d0%b5%d0%bb%d1%8c%d1%81%d0%ba%d0%be%d0%b5-%d1%81%d0%be%d0%b3%d0%bb%d0%b0%d1%88%d0%b5%d0%bd%d0%b8%d0%b5'),
(456, 2, '_wp_trash_meta_status', 'publish'),
(457, 2, '_wp_trash_meta_time', '1762881917'),
(458, 2, '_wp_desired_post_slug', 'sample-page'),
(459, 22, '_wp_trash_meta_status', 'publish'),
(460, 22, '_wp_trash_meta_time', '1762881917'),
(461, 22, '_wp_desired_post_slug', '%d0%bf%d1%81%d0%b8%d1%85%d0%b8%d0%b0%d1%82%d1%80%d0%b8%d1%8f'),
(462, 23, '_wp_trash_meta_status', 'publish'),
(463, 23, '_wp_trash_meta_time', '1762881917'),
(464, 23, '_wp_desired_post_slug', '%d1%80%d0%b5%d0%b0%d0%b1%d0%b8%d0%bb%d0%b8%d1%82%d0%b0%d1%86%d0%b8%d1%8f'),
(465, 24, '_wp_trash_meta_status', 'publish'),
(466, 24, '_wp_trash_meta_time', '1762881917'),
(467, 24, '_wp_desired_post_slug', '%d1%81%d0%bf%d0%b5%d1%86%d0%b8%d0%b0%d0%bb%d0%b8%d1%81%d1%82%d1%8b'),
(468, 10, '_wp_trash_meta_status', 'publish'),
(469, 10, '_wp_trash_meta_time', '1762881917'),
(470, 10, '_wp_desired_post_slug', '%d1%81%d1%82%d0%b0%d1%82%d1%8c%d0%b8'),
(471, 42, '_wp_trash_meta_status', 'publish'),
(472, 42, '_wp_trash_meta_time', '1762881917'),
(473, 42, '_wp_desired_post_slug', '%d1%82%d0%b5%d0%bb%d0%b5%d0%b3%d1%80%d0%b0%d0%bc-%d0%b1%d0%be%d1%82-%d0%bf%d0%b5%d1%80%d0%b2%d0%be%d0%b9-%d0%bf%d0%be%d0%bc%d0%be%d1%89%d0%b8'),
(474, 44, '_wp_trash_meta_status', 'publish'),
(475, 44, '_wp_trash_meta_time', '1762881917'),
(476, 44, '_wp_desired_post_slug', '%d1%82%d0%b5%d1%81%d1%82-%d0%bd%d0%b0-%d1%81%d0%be%d0%b7%d0%b0%d0%b2%d0%b8%d1%81%d0%b8%d0%bc%d0%be%d1%81%d1%82%d1%8c'),
(477, 8, '_wp_trash_meta_status', 'publish'),
(478, 8, '_wp_trash_meta_time', '1762881924'),
(479, 8, '_wp_desired_post_slug', '%d1%86%d0%b5%d0%bd%d1%8b'),
(480, 3, '_edit_lock', '1763305831:1');

-- --------------------------------------------------------

--
-- Структура таблицы `wp_posts`
--

CREATE TABLE `wp_posts` (
  `ID` bigint(20) UNSIGNED NOT NULL,
  `post_author` bigint(20) UNSIGNED NOT NULL DEFAULT '0',
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_title` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_excerpt` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_status` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'open',
  `post_password` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `post_name` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `to_ping` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `pinged` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_parent` bigint(20) UNSIGNED NOT NULL DEFAULT '0',
  `guid` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `menu_order` int(11) NOT NULL DEFAULT '0',
  `post_type` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_count` bigint(20) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Дамп данных таблицы `wp_posts`
--

INSERT INTO `wp_posts` (`ID`, `post_author`, `post_date`, `post_date_gmt`, `post_content`, `post_title`, `post_excerpt`, `post_status`, `comment_status`, `ping_status`, `post_password`, `post_name`, `to_ping`, `pinged`, `post_modified`, `post_modified_gmt`, `post_content_filtered`, `post_parent`, `guid`, `menu_order`, `post_type`, `post_mime_type`, `comment_count`) VALUES
(1, 1, '2025-11-10 14:56:24', '2025-11-10 11:56:24', '<!-- wp:paragraph -->\n<p>Добро пожаловать в WordPress. Это ваша первая запись. Отредактируйте или удалите ее, затем начинайте создавать!</p>\n<!-- /wp:paragraph -->', 'Привет, мир!', '', 'publish', 'open', 'open', '', '%d0%bf%d1%80%d0%b8%d0%b2%d0%b5%d1%82-%d0%bc%d0%b8%d1%80', '', '', '2025-11-10 14:56:24', '2025-11-10 11:56:24', '', 0, 'http://narcology.local/?p=1', 0, 'post', '', 1),
(2, 1, '2025-11-10 14:56:24', '2025-11-10 11:56:24', '<!-- wp:paragraph -->\n<p>Это пример страницы. От записей в блоге она отличается тем, что остаётся на одном месте и отображается в меню сайта (в большинстве тем). На странице &laquo;Детали&raquo; владельцы сайтов обычно рассказывают о себе потенциальным посетителям. Например, так:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><p>Привет! Днём я курьер, а вечером &#8212; подающий надежды актёр. Это мой блог. Я живу в Ростове-на-Дону, люблю своего пса Джека и пинаколаду. (И ещё попадать под дождь.)</p></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>...или так:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><p>Компания &laquo;Штучки XYZ&raquo; была основана в 1971 году и с тех пор производит качественные штучки. Компания находится в Готэм-сити, имеет штат из более чем 2000 сотрудников и приносит много пользы жителям Готэма.</p></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>Перейдите <a href=\"http://narcology.local/wp-admin/\">в консоль</a>, чтобы удалить эту страницу и создать новые. Успехов!</p>\n<!-- /wp:paragraph -->', 'Пример страницы', '', 'trash', 'closed', 'open', '', 'sample-page__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=2', 0, 'page', '', 0),
(3, 1, '2025-11-10 14:56:24', '2025-11-10 11:56:24', '<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Кто мы</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Наш адрес сайта: http://narcology.local.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Комментарии</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Если посетитель оставляет комментарий на сайте, мы собираем данные указанные в форме комментария, а также IP адрес посетителя и данные user-agent браузера с целью определения спама.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>Анонимизированная строка создаваемая из вашего адреса email (\"хеш\") может предоставляться сервису Gravatar, чтобы определить используете ли вы его. Политика конфиденциальности Gravatar доступна здесь: https://automattic.com/privacy/ . После одобрения комментария ваше изображение профиля будет видимым публично в контексте вашего комментария.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Медиафайлы</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Если вы зарегистрированный пользователь и загружаете фотографии на сайт, вам возможно следует избегать загрузки изображений с метаданными EXIF, так как они могут содержать данные вашего месторасположения по GPS. Посетители могут извлечь эту информацию скачав изображения с сайта.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Куки</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Если вы оставляете комментарий на нашем сайте, вы можете включить сохранение вашего имени, адреса email и вебсайта в куки. Это делается для вашего удобства, чтобы не заполнять данные снова при повторном комментировании. Эти куки хранятся в течение одного года.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>Если у вас есть учетная запись на сайте и вы войдете в неё, мы установим временный куки для определения поддержки куки вашим браузером, куки не содержит никакой личной информации и удаляется при закрытии вашего браузера.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>При входе в учетную запись мы также устанавливаем несколько куки с данными входа и настройками экрана. Куки входа хранятся в течение двух дней, куки с настройками экрана - год. Если вы выберете возможность \"Запомнить меня\", данные о входе будут сохраняться в течение двух недель. При выходе из учетной записи куки входа будут удалены.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>При редактировании или публикации статьи в браузере будет сохранен дополнительный куки, он не содержит персональных данных и содержит только ID записи отредактированной вами, истекает через 1 день.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Встраиваемое содержимое других вебсайтов</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Статьи на этом сайте могут включать встраиваемое содержимое (например видео, изображения, статьи и др.), подобное содержимое ведет себя так же, как если бы посетитель зашел на другой сайт.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>Эти сайты могут собирать данные о вас, использовать куки, внедрять дополнительное отслеживание третьей стороной и следить за вашим взаимодействием с внедренным содержимым, включая отслеживание взаимодействия, если у вас есть учетная запись и вы авторизовались на том сайте.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">С кем мы делимся вашими данными</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Если вы запросите сброс пароля, ваш IP будет указан в email-сообщении о сбросе.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Как долго мы храним ваши данные</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Если вы оставляете комментарий, то сам комментарий и его метаданные сохраняются неопределенно долго. Это делается для того, чтобы определять и одобрять последующие комментарии автоматически, вместо помещения их в очередь на одобрение.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>Для пользователей с регистрацией на нашем сайте мы храним ту личную информацию, которую они указывают в своем профиле. Все пользователи могут видеть, редактировать или удалить свою информацию из профиля в любое время (кроме имени пользователя). Администрация вебсайта также может видеть и изменять эту информацию.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Какие у вас права на ваши данные</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>При наличии учетной записи на сайте или если вы оставляли комментарии, то вы можете запросить файл экспорта персональных данных, которые мы сохранили о вас, включая предоставленные вами данные. Вы также можете запросить удаление этих данных, это не включает данные, которые мы обязаны хранить в административных целях, по закону или целях безопасности.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Куда отправляются ваши данные</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Предлагаемый текст: </strong>Комментарии пользователей могут проверяться автоматическим сервисом определения спама.</p>\n<!-- /wp:paragraph -->\n', 'Политика конфиденциальности', '', 'draft', 'closed', 'open', '', 'privacy-policy', '', '', '2025-11-10 14:56:24', '2025-11-10 11:56:24', '', 0, 'http://narcology.local/?page_id=3', 0, 'page', '', 0),
(4, 0, '2025-11-10 14:56:24', '2025-11-10 11:56:24', '<!-- wp:page-list /-->', 'Навигация', '', 'publish', 'closed', 'closed', '', 'navigation', '', '', '2025-11-10 14:56:24', '2025-11-10 11:56:24', '', 0, 'http://narcology.local/2025/11/10/navigation/', 0, 'wp_navigation', '', 0),
(6, 1, '2025-11-10 17:48:27', '2025-11-10 14:48:27', '{\"version\": 3, \"isGlobalStylesUserThemeJSON\": true }', 'Custom Styles', '', 'publish', 'closed', 'closed', '', 'wp-global-styles-narcology', '', '', '2025-11-10 17:48:27', '2025-11-10 14:48:27', '', 0, 'http://narcology.local/2025/11/10/wp-global-styles-narcology/', 0, 'wp_global_styles', '', 0),
(7, 1, '2025-11-11 12:47:07', '2025-11-11 09:47:07', '{\n    \"narcology::nav_menu_locations[middle_menu]\": {\n        \"value\": 0,\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 09:45:25\"\n    },\n    \"nav_menu_item[-4008936508482629600]\": {\n        \"value\": false,\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 09:46:25\"\n    },\n    \"nav_menus_created_posts\": {\n        \"value\": [\n            8,\n            9,\n            10,\n            11\n        ],\n        \"type\": \"option\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 09:47:07\"\n    },\n    \"nav_menu_item[-4829288544246174000]\": {\n        \"value\": {\n            \"object_id\": 8,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 1,\n            \"type\": \"post_type\",\n            \"title\": \"\\u0426\\u0435\\u043d\\u044b\",\n            \"url\": \"http://narcology.local/?page_id=8\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 5,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 09:46:41\"\n    },\n    \"nav_menu_item[-2210874589819050000]\": {\n        \"value\": {\n            \"object_id\": 9,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 2,\n            \"type\": \"post_type\",\n            \"title\": \"\\u041e \\u043a\\u043b\\u0438\\u043d\\u0438\\u043a\\u0435\",\n            \"url\": \"http://narcology.local/?page_id=9\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 5,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 09:47:07\"\n    },\n    \"nav_menu_item[-7840438078281789000]\": {\n        \"value\": {\n            \"object_id\": 10,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 3,\n            \"type\": \"post_type\",\n            \"title\": \"\\u0421\\u0442\\u0430\\u0442\\u044c\\u0438\",\n            \"url\": \"http://narcology.local/?page_id=10\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 5,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 09:47:07\"\n    },\n    \"nav_menu_item[-8985044222721316000]\": {\n        \"value\": {\n            \"object_id\": 11,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 4,\n            \"type\": \"post_type\",\n            \"title\": \"\\u041a\\u043e\\u043d\\u0442\\u0430\\u043a\\u0442\\u044b\",\n            \"url\": \"http://narcology.local/?page_id=11\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 5,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 09:47:07\"\n    }\n}', '', '', 'trash', 'closed', 'closed', '', '5d30a93a-b408-47d0-a39f-becf123fc867', '', '', '2025-11-11 12:47:07', '2025-11-11 09:47:07', '', 0, 'http://narcology.local/?p=7', 0, 'customize_changeset', '', 0),
(8, 1, '2025-11-11 12:47:07', '2025-11-11 09:47:07', '', 'Цены', '', 'trash', 'closed', 'closed', '', '%d1%86%d0%b5%d0%bd%d1%8b__trashed', '', '', '2025-11-11 20:25:24', '2025-11-11 17:25:24', '', 0, 'http://narcology.local/?page_id=8', 0, 'page', '', 0),
(9, 1, '2025-11-11 12:47:07', '2025-11-11 09:47:07', '', 'О клинике', '', 'trash', 'closed', 'closed', '', '%d0%be-%d0%ba%d0%bb%d0%b8%d0%bd%d0%b8%d0%ba%d0%b5__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=9', 0, 'page', '', 0),
(10, 1, '2025-11-11 12:47:07', '2025-11-11 09:47:07', '', 'Статьи', '', 'trash', 'closed', 'closed', '', '%d1%81%d1%82%d0%b0%d1%82%d1%8c%d0%b8__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=10', 0, 'page', '', 0),
(11, 1, '2025-11-11 12:47:07', '2025-11-11 09:47:07', '', 'Контакты', '', 'trash', 'closed', 'closed', '', '%d0%ba%d0%be%d0%bd%d1%82%d0%b0%d0%ba%d1%82%d1%8b__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=11', 0, 'page', '', 0),
(12, 1, '2025-11-11 12:47:07', '2025-11-11 09:47:07', '', 'Цены', '', 'inherit', 'closed', 'closed', '', '8-revision-v1', '', '', '2025-11-11 12:47:07', '2025-11-11 09:47:07', '', 8, 'http://narcology.local/?p=12', 0, 'revision', '', 0),
(13, 1, '2025-11-11 12:47:07', '2025-11-11 09:47:07', '', 'О клинике', '', 'inherit', 'closed', 'closed', '', '9-revision-v1', '', '', '2025-11-11 12:47:07', '2025-11-11 09:47:07', '', 9, 'http://narcology.local/?p=13', 0, 'revision', '', 0),
(14, 1, '2025-11-11 12:47:07', '2025-11-11 09:47:07', '', 'Статьи', '', 'inherit', 'closed', 'closed', '', '10-revision-v1', '', '', '2025-11-11 12:47:07', '2025-11-11 09:47:07', '', 10, 'http://narcology.local/?p=14', 0, 'revision', '', 0),
(15, 1, '2025-11-11 12:47:07', '2025-11-11 09:47:07', '', 'Контакты', '', 'inherit', 'closed', 'closed', '', '11-revision-v1', '', '', '2025-11-11 12:47:07', '2025-11-11 09:47:07', '', 11, 'http://narcology.local/?p=15', 0, 'revision', '', 0),
(20, 1, '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 'Алкоголизм', '', 'trash', 'closed', 'closed', '', '%d0%b0%d0%bb%d0%ba%d0%be%d0%b3%d0%be%d0%bb%d0%b8%d0%b7%d0%bc__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=20', 0, 'page', '', 0),
(21, 1, '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 'Наркомания', '', 'trash', 'closed', 'closed', '', '%d0%bd%d0%b0%d1%80%d0%ba%d0%be%d0%bc%d0%b0%d0%bd%d0%b8%d1%8f__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=21', 0, 'page', '', 0),
(22, 1, '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 'Психиатрия', '', 'trash', 'closed', 'closed', '', '%d0%bf%d1%81%d0%b8%d1%85%d0%b8%d0%b0%d1%82%d1%80%d0%b8%d1%8f__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=22', 0, 'page', '', 0),
(23, 1, '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 'Реабилитация', '', 'trash', 'closed', 'closed', '', '%d1%80%d0%b5%d0%b0%d0%b1%d0%b8%d0%bb%d0%b8%d1%82%d0%b0%d1%86%d0%b8%d1%8f__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=23', 0, 'page', '', 0),
(24, 1, '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 'Специалисты', '', 'trash', 'closed', 'closed', '', '%d1%81%d0%bf%d0%b5%d1%86%d0%b8%d0%b0%d0%bb%d0%b8%d1%81%d1%82%d1%8b__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=24', 0, 'page', '', 0),
(25, 1, '2025-11-11 12:48:58', '2025-11-11 09:48:58', '{\n    \"nav_menus_created_posts\": {\n        \"value\": [\n            20,\n            21,\n            22,\n            23,\n            24\n        ],\n        \"type\": \"option\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 09:48:58\"\n    },\n    \"nav_menu_item[-7093288502603161000]\": {\n        \"value\": {\n            \"object_id\": 20,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 1,\n            \"type\": \"post_type\",\n            \"title\": \"\\u0410\\u043b\\u043a\\u043e\\u0433\\u043e\\u043b\\u0438\\u0437\\u043c\",\n            \"url\": \"http://narcology.local/?page_id=20\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 6,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 09:48:58\"\n    },\n    \"nav_menu_item[-1644469285395197000]\": {\n        \"value\": {\n            \"object_id\": 21,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 2,\n            \"type\": \"post_type\",\n            \"title\": \"\\u041d\\u0430\\u0440\\u043a\\u043e\\u043c\\u0430\\u043d\\u0438\\u044f\",\n            \"url\": \"http://narcology.local/?page_id=21\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 6,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 09:48:58\"\n    },\n    \"nav_menu_item[-5541513798589276000]\": {\n        \"value\": {\n            \"object_id\": 22,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 3,\n            \"type\": \"post_type\",\n            \"title\": \"\\u041f\\u0441\\u0438\\u0445\\u0438\\u0430\\u0442\\u0440\\u0438\\u044f\",\n            \"url\": \"http://narcology.local/?page_id=22\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 6,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 09:48:58\"\n    },\n    \"nav_menu_item[-9118289827236173000]\": {\n        \"value\": {\n            \"object_id\": 23,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 4,\n            \"type\": \"post_type\",\n            \"title\": \"\\u0420\\u0435\\u0430\\u0431\\u0438\\u043b\\u0438\\u0442\\u0430\\u0446\\u0438\\u044f\",\n            \"url\": \"http://narcology.local/?page_id=23\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 6,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 09:48:58\"\n    },\n    \"nav_menu_item[-4930626767981246000]\": {\n        \"value\": {\n            \"object_id\": 24,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 5,\n            \"type\": \"post_type\",\n            \"title\": \"\\u0421\\u043f\\u0435\\u0446\\u0438\\u0430\\u043b\\u0438\\u0441\\u0442\\u044b\",\n            \"url\": \"http://narcology.local/?page_id=24\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 6,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 09:48:58\"\n    }\n}', '', '', 'trash', 'closed', 'closed', '', '4e3522a2-5fc8-4496-a1ab-d6055c5211f2', '', '', '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 0, 'http://narcology.local/2025/11/11/4e3522a2-5fc8-4496-a1ab-d6055c5211f2/', 0, 'customize_changeset', '', 0),
(26, 1, '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 'Алкоголизм', '', 'inherit', 'closed', 'closed', '', '20-revision-v1', '', '', '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 20, 'http://narcology.local/?p=26', 0, 'revision', '', 0),
(27, 1, '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 'Наркомания', '', 'inherit', 'closed', 'closed', '', '21-revision-v1', '', '', '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 21, 'http://narcology.local/?p=27', 0, 'revision', '', 0),
(28, 1, '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 'Психиатрия', '', 'inherit', 'closed', 'closed', '', '22-revision-v1', '', '', '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 22, 'http://narcology.local/?p=28', 0, 'revision', '', 0),
(29, 1, '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 'Реабилитация', '', 'inherit', 'closed', 'closed', '', '23-revision-v1', '', '', '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 23, 'http://narcology.local/?p=29', 0, 'revision', '', 0),
(30, 1, '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 'Специалисты', '', 'inherit', 'closed', 'closed', '', '24-revision-v1', '', '', '2025-11-11 12:48:58', '2025-11-11 09:48:58', '', 24, 'http://narcology.local/?p=30', 0, 'revision', '', 0),
(36, 1, '2025-11-11 12:49:23', '2025-11-11 09:49:23', '{\n    \"narcology::nav_menu_locations[header_menu]\": {\n        \"value\": 5,\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 09:49:23\"\n    }\n}', '', '', 'trash', 'closed', 'closed', '', 'b76a92f6-2c1f-4da5-8719-950ca1f7b128', '', '', '2025-11-11 12:49:23', '2025-11-11 09:49:23', '', 0, 'http://narcology.local/2025/11/11/b76a92f6-2c1f-4da5-8719-950ca1f7b128/', 0, 'customize_changeset', '', 0),
(37, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'Пользовательское соглашение', '', 'trash', 'closed', 'closed', '', '%d0%bf%d0%be%d0%bb%d1%8c%d0%b7%d0%be%d0%b2%d0%b0%d1%82%d0%b5%d0%bb%d1%8c%d1%81%d0%ba%d0%be%d0%b5-%d1%81%d0%be%d0%b3%d0%bb%d0%b0%d1%88%d0%b5%d0%bd%d0%b8%d0%b5__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=37', 0, 'page', '', 0),
(38, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '{\n    \"nav_menus_created_posts\": {\n        \"value\": [\n            37,\n            39,\n            40,\n            41,\n            42,\n            43,\n            44,\n            45\n        ],\n        \"type\": \"option\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 10:05:04\"\n    },\n    \"nav_menu_item[-5303814441454164000]\": {\n        \"value\": {\n            \"object_id\": 37,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 1,\n            \"type\": \"post_type\",\n            \"title\": \"\\u041f\\u043e\\u043b\\u044c\\u0437\\u043e\\u0432\\u0430\\u0442\\u0435\\u043b\\u044c\\u0441\\u043a\\u043e\\u0435 \\u0441\\u043e\\u0433\\u043b\\u0430\\u0448\\u0435\\u043d\\u0438\\u0435\",\n            \"url\": \"http://narcology.local/?page_id=37\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 7,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 10:03:22\"\n    },\n    \"nav_menu_item[-1105452846871156700]\": {\n        \"value\": {\n            \"object_id\": 39,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 2,\n            \"type\": \"post_type\",\n            \"title\": \"\\u041f\\u043e\\u043b\\u0438\\u0442\\u0438\\u043a\\u0430 \\u043a\\u043e\\u043d\\u0444\\u0438\\u0434\\u0435\\u043d\\u0446\\u0438\\u0430\\u043b\\u044c\\u043d\\u043e\\u0441\\u0442\\u0438\",\n            \"url\": \"http://narcology.local/?page_id=39\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 7,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 10:04:04\"\n    },\n    \"nav_menu_item[-1363517186918898700]\": {\n        \"value\": {\n            \"object_id\": 40,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 3,\n            \"type\": \"post_type\",\n            \"title\": \"\\u041a\\u0430\\u0440\\u0442\\u0430 \\u0441\\u0430\\u0439\\u0442\\u0430\",\n            \"url\": \"http://narcology.local/?page_id=40\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 7,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 10:04:16\"\n    },\n    \"nav_menu_item[-9041577416416322000]\": {\n        \"value\": {\n            \"object_id\": 41,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 4,\n            \"type\": \"post_type\",\n            \"title\": \"\\u0412\\u044b \\u043c\\u043e\\u0436\\u0435\\u0442\\u0435 \\u0432\\u044b\\u0437\\u0432\\u0430\\u0442\\u044c \\u043c\\u043e\\u0431\\u0438\\u043b\\u044c\\u043d\\u044b\\u0435 \\u0431\\u0440\\u0438\\u0433\\u0430\\u0434\\u044b \\u0432 \\u043b\\u044e\\u0431\\u043e\\u0439 \\u0440\\u0435\\u0433\\u0438\\u043e\\u043d\",\n            \"url\": \"http://narcology.local/?page_id=41\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 7,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 10:04:26\"\n    },\n    \"nav_menu_item[-206059313441459200]\": {\n        \"value\": {\n            \"object_id\": 42,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 5,\n            \"type\": \"post_type\",\n            \"title\": \"\\u0422\\u0435\\u043b\\u0435\\u0433\\u0440\\u0430\\u043c-\\u0431\\u043e\\u0442 \\u043f\\u0435\\u0440\\u0432\\u043e\\u0439 \\u043f\\u043e\\u043c\\u043e\\u0449\\u0438\",\n            \"url\": \"http://narcology.local/?page_id=42\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 7,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 10:04:34\"\n    },\n    \"nav_menu_item[-4155256253704472600]\": {\n        \"value\": {\n            \"object_id\": 43,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 6,\n            \"type\": \"post_type\",\n            \"title\": \"FAQ\",\n            \"url\": \"http://narcology.local/?page_id=43\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 7,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 10:04:45\"\n    },\n    \"nav_menu_item[-6446866325057457000]\": {\n        \"value\": {\n            \"object_id\": 44,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 7,\n            \"type\": \"post_type\",\n            \"title\": \"\\u0422\\u0435\\u0441\\u0442 \\u043d\\u0430 \\u0441\\u043e\\u0437\\u0430\\u0432\\u0438\\u0441\\u0438\\u043c\\u043e\\u0441\\u0442\\u044c\",\n            \"url\": \"http://narcology.local/?page_id=44\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 7,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 10:04:53\"\n    },\n    \"nav_menu_item[-3868953453519910000]\": {\n        \"value\": {\n            \"object_id\": 45,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 8,\n            \"type\": \"post_type\",\n            \"title\": \"\\u041a\\u043e\\u043d\\u0441\\u0443\\u043b\\u044c\\u0442\\u0430\\u0446\\u0438\\u044f \\u043d\\u0430\\u0440\\u043a\\u043e\\u043b\\u043e\\u0433\\u0430\",\n            \"url\": \"http://narcology.local/?page_id=45\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 7,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 10:05:04\"\n    }\n}', '', '', 'trash', 'closed', 'closed', '', '92b11640-8cd4-4837-8576-d13bc3eb1ccf', '', '', '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 0, 'http://narcology.local/?p=38', 0, 'customize_changeset', '', 0),
(39, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'Политика конфиденциальности', '', 'trash', 'closed', 'closed', '', '%d0%bf%d0%be%d0%bb%d0%b8%d1%82%d0%b8%d0%ba%d0%b0-%d0%ba%d0%be%d0%bd%d1%84%d0%b8%d0%b4%d0%b5%d0%bd%d1%86%d0%b8%d0%b0%d0%bb%d1%8c%d0%bd%d0%be%d1%81%d1%82%d0%b8__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=39', 0, 'page', '', 0),
(40, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'Карта сайта', '', 'trash', 'closed', 'closed', '', '%d0%ba%d0%b0%d1%80%d1%82%d0%b0-%d1%81%d0%b0%d0%b9%d1%82%d0%b0__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=40', 0, 'page', '', 0),
(41, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'Вы можете вызвать мобильные бригады в любой регион', '', 'trash', 'closed', 'closed', '', '%d0%b2%d1%8b-%d0%bc%d0%be%d0%b6%d0%b5%d1%82%d0%b5-%d0%b2%d1%8b%d0%b7%d0%b2%d0%b0%d1%82%d1%8c-%d0%bc%d0%be%d0%b1%d0%b8%d0%bb%d1%8c%d0%bd%d1%8b%d0%b5-%d0%b1%d1%80%d0%b8%d0%b3%d0%b0%d0%b4%d1%8b__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=41', 0, 'page', '', 0),
(42, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'Телеграм-бот первой помощи', '', 'trash', 'closed', 'closed', '', '%d1%82%d0%b5%d0%bb%d0%b5%d0%b3%d1%80%d0%b0%d0%bc-%d0%b1%d0%be%d1%82-%d0%bf%d0%b5%d1%80%d0%b2%d0%be%d0%b9-%d0%bf%d0%be%d0%bc%d0%be%d1%89%d0%b8__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=42', 0, 'page', '', 0),
(43, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'FAQ', '', 'trash', 'closed', 'closed', '', 'faq__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=43', 0, 'page', '', 0),
(44, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'Тест на созависимость', '', 'trash', 'closed', 'closed', '', '%d1%82%d0%b5%d1%81%d1%82-%d0%bd%d0%b0-%d1%81%d0%be%d0%b7%d0%b0%d0%b2%d0%b8%d1%81%d0%b8%d0%bc%d0%be%d1%81%d1%82%d1%8c__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=44', 0, 'page', '', 0),
(45, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'Консультация нарколога', '', 'trash', 'closed', 'closed', '', '%d0%ba%d0%be%d0%bd%d1%81%d1%83%d0%bb%d1%8c%d1%82%d0%b0%d1%86%d0%b8%d1%8f-%d0%bd%d0%b0%d1%80%d0%ba%d0%be%d0%bb%d0%be%d0%b3%d0%b0__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=45', 0, 'page', '', 0),
(46, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'Пользовательское соглашение', '', 'inherit', 'closed', 'closed', '', '37-revision-v1', '', '', '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 37, 'http://narcology.local/?p=46', 0, 'revision', '', 0),
(47, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'Политика конфиденциальности', '', 'inherit', 'closed', 'closed', '', '39-revision-v1', '', '', '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 39, 'http://narcology.local/?p=47', 0, 'revision', '', 0),
(48, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'Карта сайта', '', 'inherit', 'closed', 'closed', '', '40-revision-v1', '', '', '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 40, 'http://narcology.local/?p=48', 0, 'revision', '', 0),
(49, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'Вы можете вызвать мобильные бригады в любой регион', '', 'inherit', 'closed', 'closed', '', '41-revision-v1', '', '', '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 41, 'http://narcology.local/?p=49', 0, 'revision', '', 0),
(50, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'Телеграм-бот первой помощи', '', 'inherit', 'closed', 'closed', '', '42-revision-v1', '', '', '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 42, 'http://narcology.local/?p=50', 0, 'revision', '', 0),
(51, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'FAQ', '', 'inherit', 'closed', 'closed', '', '43-revision-v1', '', '', '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 43, 'http://narcology.local/?p=51', 0, 'revision', '', 0),
(52, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'Тест на созависимость', '', 'inherit', 'closed', 'closed', '', '44-revision-v1', '', '', '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 44, 'http://narcology.local/?p=52', 0, 'revision', '', 0),
(53, 1, '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 'Консультация нарколога', '', 'inherit', 'closed', 'closed', '', '45-revision-v1', '', '', '2025-11-11 13:05:04', '2025-11-11 10:05:04', '', 45, 'http://narcology.local/?p=53', 0, 'revision', '', 0),
(62, 1, '2025-11-11 13:43:39', '0000-00-00 00:00:00', '', 'Черновик', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2025-11-11 13:43:39', '0000-00-00 00:00:00', '', 0, 'http://narcology.local/?page_id=62', 0, 'page', '', 0),
(63, 1, '2025-11-11 14:16:00', '2025-11-11 11:16:00', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n\n[screen]\n[screen_title]ПОПУЛЯРНЫЕ УСЛУГИ[/screen_title]\n[screen_popular_services]\n[screen_popular_services_media]/wp-content/themes/narcology/assets/images/header_icons/services-img.png[/screen_popular_services_media]\n[screen_popular_services_blocks]\n[screen_popular_services_block]\n[screen_popular_services_block_header]\n[screen_popular_services_block_icon]/wp-content/themes/narcology/assets/images/header_icons/service-icon.svg[/screen_popular_services_block_icon]\n[screen_popular_services_block_title]Нужна быстрая помощь[/screen_popular_services_block_title]\n[/screen_popular_services_block_header]\n[screen_popular_services_group_title]Лечение алкоголизма в Донецке (ДНР)[/screen_popular_services_group_title]\n[screen_popular_services_list]\n[screen_popular_services_item]Нарколог на дом в Донецке (ДНР)|от 2 400 руб.[/screen_popular_services_item]\n[screen_popular_services_item]Срочный вывод из запоя|от 1 550 руб.[/screen_popular_services_item]\n[screen_popular_services_item]Капельница от запоя|от 1 900 руб.[/screen_popular_services_item]\n[/screen_popular_services_list]\n[/screen_popular_services_block]\n[screen_popular_services_block]\n[screen_popular_services_block_header]\n[screen_popular_services_block_icon]/wp-content/themes/narcology/assets/images/header_icons/service-icon.svg[/screen_popular_services_block_icon]\n[screen_popular_services_block_title]Нужно комплексное лечение[/screen_popular_services_block_title]\n[/screen_popular_services_block_header]\n[screen_popular_services_group_title]Наркомания[/screen_popular_services_group_title]\n[screen_popular_services_list]\n[screen_popular_services_item]УБОД|от 20 000 руб.[/screen_popular_services_item]\n[/screen_popular_services_list]\n[/screen_popular_services_block]\n[/screen_popular_services_blocks]\n[/screen_popular_services]\n[/screen]\n\n[screen]\n[screen_title_bg]Особенности лечения[/screen_title_bg]\n[screen_treatment_features]\n[screen_treatment_features_subtitle]Окажем помощь там, где вам будет удобнее[/screen_treatment_features_subtitle]\n[screen_treatment_features_cards]\n[screen_treatment_features_card]\n[screen_treatment_features_card_icon]/wp-content/themes/narcology/assets/images/header_icons/treament-card-icon.svg[/screen_treatment_features_card_icon]\n[screen_treatment_features_card_title]На дому[/screen_treatment_features_card_title]\n[screen_treatment_features_card_list]\n[screen_treatment_features_card_item]Круглосуточная готовность к выезду.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Быстрое прибытие врача-нарколога.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Осмотр, диагностика больного.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Детоксикация организма зависимого.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Врач находится с пациентом 2–3 часа.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Психотерапевтическая беседа.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]<b>100% анонимность.</b>[/screen_treatment_features_card_item]\n[/screen_treatment_features_card_list]\n[screen_treatment_features_card_button]ХОЧУ ЛЕЧИТЬСЯ НА ДОМУ[/screen_treatment_features_card_button]\n[/screen_treatment_features_card]\n[screen_treatment_features_card]\n[screen_treatment_features_card_icon]/wp-content/themes/narcology/assets/images/header_icons/treament-card-icon.svg[/screen_treatment_features_card_icon]\n[screen_treatment_features_card_title]В стационаре[/screen_treatment_features_card_title]\n[screen_treatment_features_card_list]\n[screen_treatment_features_card_item]Полное обследование организма.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Корректировка лечения при необходимости.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Возможность закодироваться после детоксикации.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Профессиональная психотерапия.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Комплексный подход.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Одно, двух или трёхместные палаты.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]<b>100% анонимность.</b>[/screen_treatment_features_card_item]\n[/screen_treatment_features_card_list]\n[screen_treatment_features_card_button]ХОЧУ ЛЕЧИТЬСЯ В КЛИНИКЕ[/screen_treatment_features_card_button]\n[/screen_treatment_features_card]\n[/screen_treatment_features_cards]\n[/screen_treatment_features]\n[/screen]\n<!-- /wp:shortcode -->', 'Главная', '', 'publish', 'closed', 'closed', '', 'main-page', '', '', '2025-11-17 12:53:50', '2025-11-17 09:53:50', '', 0, 'http://narcology.local/?page_id=63', 0, 'page', '', 0),
(64, 1, '2025-11-11 13:59:03', '0000-00-00 00:00:00', '', 'Черновик', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2025-11-11 13:59:03', '0000-00-00 00:00:00', '', 0, 'http://narcology.local/?page_id=64', 0, 'page', '', 0),
(65, 1, '2025-11-11 14:16:00', '2025-11-11 11:16:00', '', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-11 14:16:00', '2025-11-11 11:16:00', '', 63, 'http://narcology.local/?p=65', 0, 'revision', '', 0),
(66, 1, '2025-11-11 16:02:23', '2025-11-11 13:02:23', '', 'Вызов нарколога на дом', '', 'trash', 'closed', 'closed', '', '%d0%b2%d1%8b%d0%b7%d0%be%d0%b2-%d0%bd%d0%b0%d1%80%d0%ba%d0%be%d0%bb%d0%be%d0%b3%d0%b0-%d0%bd%d0%b0-%d0%b4%d0%be%d0%bc__trashed', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 0, 'http://narcology.local/?page_id=66', 0, 'page', '', 0),
(67, 1, '2025-11-11 16:02:23', '2025-11-11 13:02:23', '{\n    \"nav_menus_created_posts\": {\n        \"value\": [\n            66\n        ],\n        \"type\": \"option\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 13:02:23\"\n    },\n    \"nav_menu_item[-201710485206497280]\": {\n        \"value\": {\n            \"object_id\": 20,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 1,\n            \"type\": \"post_type\",\n            \"title\": \"\",\n            \"url\": \"http://narcology.local/%d0%b0%d0%bb%d0%ba%d0%be%d0%b3%d0%be%d0%bb%d0%b8%d0%b7%d0%bc/\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 8,\n            \"_invalid\": false,\n            \"original_title\": \"\\u0410\\u043b\\u043a\\u043e\\u0433\\u043e\\u043b\\u0438\\u0437\\u043c\",\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 13:02:23\"\n    },\n    \"nav_menu_item[-6377272544901729000]\": {\n        \"value\": {\n            \"object_id\": 66,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 2,\n            \"type\": \"post_type\",\n            \"title\": \"\\u0412\\u044b\\u0437\\u043e\\u0432 \\u043d\\u0430\\u0440\\u043a\\u043e\\u043b\\u043e\\u0433\\u0430 \\u043d\\u0430 \\u0434\\u043e\\u043c\",\n            \"url\": \"http://narcology.local/?page_id=66\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 8,\n            \"_invalid\": false,\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 13:02:23\"\n    },\n    \"nav_menu_item[-863344928639890400]\": {\n        \"value\": {\n            \"object_id\": 22,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 3,\n            \"type\": \"post_type\",\n            \"title\": \"\",\n            \"url\": \"http://narcology.local/%d0%bf%d1%81%d0%b8%d1%85%d0%b8%d0%b0%d1%82%d1%80%d0%b8%d1%8f/\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 8,\n            \"_invalid\": false,\n            \"original_title\": \"\\u041f\\u0441\\u0438\\u0445\\u0438\\u0430\\u0442\\u0440\\u0438\\u044f\",\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 13:02:23\"\n    },\n    \"nav_menu_item[-4915294364362033000]\": {\n        \"value\": {\n            \"object_id\": 23,\n            \"object\": \"page\",\n            \"menu_item_parent\": 0,\n            \"position\": 4,\n            \"type\": \"post_type\",\n            \"title\": \"\",\n            \"url\": \"http://narcology.local/%d1%80%d0%b5%d0%b0%d0%b1%d0%b8%d0%bb%d0%b8%d1%82%d0%b0%d1%86%d0%b8%d1%8f/\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": 8,\n            \"_invalid\": false,\n            \"original_title\": \"\\u0420\\u0435\\u0430\\u0431\\u0438\\u043b\\u0438\\u0442\\u0430\\u0446\\u0438\\u044f\",\n            \"type_label\": \"\\u0421\\u0442\\u0440\\u0430\\u043d\\u0438\\u0446\\u0430\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 13:02:23\"\n    }\n}', '', '', 'trash', 'closed', 'closed', '', 'edd5490f-c947-4fdc-99e3-2e5999ae8b7a', '', '', '2025-11-11 16:02:23', '2025-11-11 13:02:23', '', 0, 'http://narcology.local/2025/11/11/edd5490f-c947-4fdc-99e3-2e5999ae8b7a/', 0, 'customize_changeset', '', 0),
(68, 1, '2025-11-11 16:02:23', '2025-11-11 13:02:23', '', 'Вызов нарколога на дом', '', 'inherit', 'closed', 'closed', '', '66-revision-v1', '', '', '2025-11-11 16:02:23', '2025-11-11 13:02:23', '', 66, 'http://narcology.local/?p=68', 0, 'revision', '', 0),
(73, 1, '2025-11-11 18:22:03', '0000-00-00 00:00:00', '{\n    \"show_on_front\": {\n        \"value\": \"page\",\n        \"type\": \"option\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 15:22:03\"\n    },\n    \"page_on_front\": {\n        \"value\": \"63\",\n        \"type\": \"option\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2025-11-11 15:22:03\"\n    }\n}', '', '', 'auto-draft', 'closed', 'closed', '', 'e8e11cbd-6658-42a8-b36b-c4a30aacd8ad', '', '', '2025-11-11 18:22:03', '0000-00-00 00:00:00', '', 0, 'http://narcology.local/?p=73', 0, 'customize_changeset', '', 0),
(74, 1, '2025-11-11 18:27:45', '2025-11-11 15:27:45', '', 'Цены', '', 'publish', 'closed', 'closed', '', '%d1%86%d0%b5%d0%bd%d1%8b', '', '', '2025-11-11 18:27:45', '2025-11-11 15:27:45', '', 0, 'http://narcology.local/?p=74', 1, 'nav_menu_item', '', 0),
(75, 1, '2025-11-11 18:27:45', '2025-11-11 15:27:45', '', 'О клинике', '', 'publish', 'closed', 'closed', '', '%d0%be-%d0%ba%d0%bb%d0%b8%d0%bd%d0%b8%d0%ba%d0%b5', '', '', '2025-11-11 18:27:45', '2025-11-11 15:27:45', '', 0, 'http://narcology.local/?p=75', 2, 'nav_menu_item', '', 0),
(76, 1, '2025-11-11 18:27:45', '2025-11-11 15:27:45', '', 'Статьи', '', 'publish', 'closed', 'closed', '', '%d1%81%d1%82%d0%b0%d1%82%d1%8c%d0%b8', '', '', '2025-11-11 18:27:45', '2025-11-11 15:27:45', '', 0, 'http://narcology.local/?p=76', 3, 'nav_menu_item', '', 0);
INSERT INTO `wp_posts` (`ID`, `post_author`, `post_date`, `post_date_gmt`, `post_content`, `post_title`, `post_excerpt`, `post_status`, `comment_status`, `ping_status`, `post_password`, `post_name`, `to_ping`, `pinged`, `post_modified`, `post_modified_gmt`, `post_content_filtered`, `post_parent`, `guid`, `menu_order`, `post_type`, `post_mime_type`, `comment_count`) VALUES
(77, 1, '2025-11-11 18:27:45', '2025-11-11 15:27:45', '', 'Контакты', '', 'publish', 'closed', 'closed', '', '%d0%ba%d0%be%d0%bd%d1%82%d0%b0%d0%ba%d1%82%d1%8b', '', '', '2025-11-11 18:27:45', '2025-11-11 15:27:45', '', 0, 'http://narcology.local/?p=77', 4, 'nav_menu_item', '', 0),
(78, 1, '2025-11-11 20:17:02', '2025-11-11 17:17:02', '', 'Алкоголизм', '', 'publish', 'closed', 'closed', '', '%d0%b0%d0%bb%d0%ba%d0%be%d0%b3%d0%be%d0%bb%d0%b8%d0%b7%d0%bc', '', '', '2025-11-11 20:17:02', '2025-11-11 17:17:02', '', 0, 'http://narcology.local/?p=78', 1, 'nav_menu_item', '', 0),
(79, 1, '2025-11-11 20:17:02', '2025-11-11 17:17:02', '', 'Вызов нарколога на дом', '', 'publish', 'closed', 'closed', '', '%d0%b2%d1%8b%d0%b7%d0%be%d0%b2-%d0%bd%d0%b0%d1%80%d0%ba%d0%be%d0%bb%d0%be%d0%b3%d0%b0-%d0%bd%d0%b0-%d0%b4%d0%be%d0%bc', '', '', '2025-11-11 20:17:02', '2025-11-11 17:17:02', '', 0, 'http://narcology.local/?p=79', 2, 'nav_menu_item', '', 0),
(80, 1, '2025-11-11 20:17:02', '2025-11-11 17:17:02', '', 'Психиатрия', '', 'publish', 'closed', 'closed', '', '%d0%bf%d1%81%d0%b8%d1%85%d0%b8%d0%b0%d1%82%d1%80%d0%b8%d1%8f', '', '', '2025-11-11 20:17:02', '2025-11-11 17:17:02', '', 0, 'http://narcology.local/?p=80', 3, 'nav_menu_item', '', 0),
(81, 1, '2025-11-11 20:17:02', '2025-11-11 17:17:02', '', 'Реабилитация', '', 'publish', 'closed', 'closed', '', '%d1%80%d0%b5%d0%b0%d0%b1%d0%b8%d0%bb%d0%b8%d1%82%d0%b0%d1%86%d0%b8%d1%8f', '', '', '2025-11-11 20:17:02', '2025-11-11 17:17:02', '', 0, 'http://narcology.local/?p=81', 4, 'nav_menu_item', '', 0),
(82, 1, '2025-11-11 20:16:21', '0000-00-00 00:00:00', '', 'Алкоголизм', '', 'draft', 'closed', 'closed', '', '', '', '', '2025-11-11 20:16:21', '0000-00-00 00:00:00', '', 0, 'http://narcology.local/?p=82', 1, 'nav_menu_item', '', 0),
(83, 1, '2025-11-11 20:19:21', '2025-11-11 17:19:21', '', 'Алкоголизм', '', 'publish', 'closed', 'closed', '', '%d0%b0%d0%bb%d0%ba%d0%be%d0%b3%d0%be%d0%bb%d0%b8%d0%b7%d0%bc-2', '', '', '2025-11-11 20:19:21', '2025-11-11 17:19:21', '', 0, 'http://narcology.local/?p=83', 1, 'nav_menu_item', '', 0),
(84, 1, '2025-11-11 20:19:21', '2025-11-11 17:19:21', '', 'Наркомания', '', 'publish', 'closed', 'closed', '', '%d0%bd%d0%b0%d1%80%d0%ba%d0%be%d0%bc%d0%b0%d0%bd%d0%b8%d1%8f', '', '', '2025-11-11 20:19:21', '2025-11-11 17:19:21', '', 0, 'http://narcology.local/?p=84', 2, 'nav_menu_item', '', 0),
(85, 1, '2025-11-11 20:19:21', '2025-11-11 17:19:21', '', 'Психиатрия', '', 'publish', 'closed', 'closed', '', '%d0%bf%d1%81%d0%b8%d1%85%d0%b8%d0%b0%d1%82%d1%80%d0%b8%d1%8f-2', '', '', '2025-11-11 20:19:21', '2025-11-11 17:19:21', '', 0, 'http://narcology.local/?p=85', 3, 'nav_menu_item', '', 0),
(86, 1, '2025-11-11 20:19:21', '2025-11-11 17:19:21', '', 'Реабилитация', '', 'publish', 'closed', 'closed', '', '%d1%80%d0%b5%d0%b0%d0%b1%d0%b8%d0%bb%d0%b8%d1%82%d0%b0%d1%86%d0%b8%d1%8f-2', '', '', '2025-11-11 20:19:21', '2025-11-11 17:19:21', '', 0, 'http://narcology.local/?p=86', 4, 'nav_menu_item', '', 0),
(87, 1, '2025-11-11 20:19:21', '2025-11-11 17:19:21', '', 'Специалисты', '', 'publish', 'closed', 'closed', '', '%d1%81%d0%bf%d0%b5%d1%86%d0%b8%d0%b0%d0%bb%d0%b8%d1%81%d1%82%d1%8b', '', '', '2025-11-11 20:19:21', '2025-11-11 17:19:21', '', 0, 'http://narcology.local/?p=87', 5, 'nav_menu_item', '', 0),
(88, 1, '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 'Пользовательское соглашение', '', 'publish', 'closed', 'closed', '', '%d0%bf%d0%be%d0%bb%d1%8c%d0%b7%d0%be%d0%b2%d0%b0%d1%82%d0%b5%d0%bb%d1%8c%d1%81%d0%ba%d0%be%d0%b5-%d1%81%d0%be%d0%b3%d0%bb%d0%b0%d1%88%d0%b5%d0%bd%d0%b8%d0%b5', '', '', '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 0, 'http://narcology.local/?p=88', 1, 'nav_menu_item', '', 0),
(89, 1, '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 'Политика конфиденциальности', '', 'publish', 'closed', 'closed', '', '%d0%bf%d0%be%d0%bb%d0%b8%d1%82%d0%b8%d0%ba%d0%b0-%d0%ba%d0%be%d0%bd%d1%84%d0%b8%d0%b4%d0%b5%d0%bd%d1%86%d0%b8%d0%b0%d0%bb%d1%8c%d0%bd%d0%be%d1%81%d1%82%d0%b8', '', '', '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 0, 'http://narcology.local/?p=89', 2, 'nav_menu_item', '', 0),
(90, 1, '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 'Карта сайта', '', 'publish', 'closed', 'closed', '', '%d0%ba%d0%b0%d1%80%d1%82%d0%b0-%d1%81%d0%b0%d0%b9%d1%82%d0%b0', '', '', '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 0, 'http://narcology.local/?p=90', 3, 'nav_menu_item', '', 0),
(91, 1, '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 'Вы можете вызвать мобильные бригады в любой регион', '', 'publish', 'closed', 'closed', '', '%d0%b2%d1%8b-%d0%bc%d0%be%d0%b6%d0%b5%d1%82%d0%b5-%d0%b2%d1%8b%d0%b7%d0%b2%d0%b0%d1%82%d1%8c-%d0%bc%d0%be%d0%b1%d0%b8%d0%bb%d1%8c%d0%bd%d1%8b%d0%b5-%d0%b1%d1%80%d0%b8%d0%b3%d0%b0%d0%b4%d1%8b-%d0%b2', '', '', '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 0, 'http://narcology.local/?p=91', 4, 'nav_menu_item', '', 0),
(92, 1, '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 'Телеграм-бот первой помощи', '', 'publish', 'closed', 'closed', '', '%d1%82%d0%b5%d0%bb%d0%b5%d0%b3%d1%80%d0%b0%d0%bc-%d0%b1%d0%be%d1%82-%d0%bf%d0%b5%d1%80%d0%b2%d0%be%d0%b9-%d0%bf%d0%be%d0%bc%d0%be%d1%89%d0%b8', '', '', '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 0, 'http://narcology.local/?p=92', 5, 'nav_menu_item', '', 0),
(93, 1, '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 'FAQ', '', 'publish', 'closed', 'closed', '', 'faq', '', '', '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 0, 'http://narcology.local/?p=93', 6, 'nav_menu_item', '', 0),
(94, 1, '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 'Консультация нарколога', '', 'publish', 'closed', 'closed', '', '%d0%ba%d0%be%d0%bd%d1%81%d1%83%d0%bb%d1%8c%d1%82%d0%b0%d1%86%d0%b8%d1%8f-%d0%bd%d0%b0%d1%80%d0%ba%d0%be%d0%bb%d0%be%d0%b3%d0%b0', '', '', '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 0, 'http://narcology.local/?p=94', 7, 'nav_menu_item', '', 0),
(95, 1, '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 'Тест на созависимость', '', 'publish', 'closed', 'closed', '', '%d1%82%d0%b5%d1%81%d1%82-%d0%bd%d0%b0-%d1%81%d0%be%d0%b7%d0%b0%d0%b2%d0%b8%d1%81%d0%b8%d0%bc%d0%be%d1%81%d1%82%d1%8c', '', '', '2025-11-11 20:23:33', '2025-11-11 17:23:33', '', 0, 'http://narcology.local/?p=95', 8, 'nav_menu_item', '', 0),
(96, 1, '2025-11-11 20:25:17', '2025-11-11 17:25:17', '<!-- wp:paragraph -->\n<p>Это пример страницы. От записей в блоге она отличается тем, что остаётся на одном месте и отображается в меню сайта (в большинстве тем). На странице &laquo;Детали&raquo; владельцы сайтов обычно рассказывают о себе потенциальным посетителям. Например, так:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><p>Привет! Днём я курьер, а вечером &#8212; подающий надежды актёр. Это мой блог. Я живу в Ростове-на-Дону, люблю своего пса Джека и пинаколаду. (И ещё попадать под дождь.)</p></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>...или так:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><p>Компания &laquo;Штучки XYZ&raquo; была основана в 1971 году и с тех пор производит качественные штучки. Компания находится в Готэм-сити, имеет штат из более чем 2000 сотрудников и приносит много пользы жителям Готэма.</p></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>Перейдите <a href=\"http://narcology.local/wp-admin/\">в консоль</a>, чтобы удалить эту страницу и создать новые. Успехов!</p>\n<!-- /wp:paragraph -->', 'Пример страницы', '', 'inherit', 'closed', 'closed', '', '2-revision-v1', '', '', '2025-11-11 20:25:17', '2025-11-11 17:25:17', '', 2, 'http://narcology.local/?p=96', 0, 'revision', '', 0),
(97, 1, '2025-11-16 18:08:40', '2025-11-16 15:08:40', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-16 18:08:40', '2025-11-16 15:08:40', '', 63, 'http://narcology.local/?p=97', 0, 'revision', '', 0),
(98, 1, '2025-11-16 18:23:01', '2025-11-16 15:23:01', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-16 18:23:01', '2025-11-16 15:23:01', '', 63, 'http://narcology.local/?p=98', 0, 'revision', '', 0),
(99, 1, '2025-11-16 18:23:35', '2025-11-16 15:23:35', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n\n[/screen_banner_cards]\n[/screen_banner]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-16 18:23:35', '2025-11-16 15:23:35', '', 63, 'http://narcology.local/?p=99', 0, 'revision', '', 0),
(101, 1, '2025-11-16 18:29:36', '2025-11-16 15:29:36', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-16 18:29:36', '2025-11-16 15:29:36', '', 63, 'http://narcology.local/?p=101', 0, 'revision', '', 0),
(102, 1, '2025-11-16 18:29:51', '2025-11-16 15:29:51', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n\n[/screen_banner_cards]\n[/screen_banner]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-16 18:29:51', '2025-11-16 15:29:51', '', 63, 'http://narcology.local/?p=102', 0, 'revision', '', 0),
(103, 1, '2025-11-16 18:30:11', '2025-11-16 15:30:11', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n\n\n[/screen_banner_cards]\n[/screen_banner]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-16 18:30:11', '2025-11-16 15:30:11', '', 63, 'http://narcology.local/?p=103', 0, 'revision', '', 0),
(104, 1, '2025-11-16 18:41:48', '2025-11-16 15:41:48', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n\n[/screen_banner_cards]\n[/screen_banner]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-16 18:41:48', '2025-11-16 15:41:48', '', 63, 'http://narcology.local/?p=104', 0, 'revision', '', 0),
(105, 1, '2025-11-16 18:44:38', '2025-11-16 15:44:38', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-16 18:44:38', '2025-11-16 15:44:38', '', 63, 'http://narcology.local/?p=105', 0, 'revision', '', 0),
(106, 1, '2025-11-16 20:01:20', '2025-11-16 17:01:20', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-16 20:01:20', '2025-11-16 17:01:20', '', 63, 'http://narcology.local/?p=106', 0, 'revision', '', 0),
(107, 1, '2025-11-16 20:10:32', '2025-11-16 17:10:32', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n\n\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-16 20:10:32', '2025-11-16 17:10:32', '', 63, 'http://narcology.local/?p=107', 0, 'revision', '', 0),
(108, 1, '2025-11-16 20:19:06', '2025-11-16 17:19:06', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-16 20:19:06', '2025-11-16 17:19:06', '', 63, 'http://narcology.local/?p=108', 0, 'revision', '', 0),
(109, 1, '2025-11-16 20:19:34', '2025-11-16 17:19:34', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-16 20:19:34', '2025-11-16 17:19:34', '', 63, 'http://narcology.local/?p=109', 0, 'revision', '', 0),
(111, 1, '2025-11-17 07:12:06', '2025-11-17 04:12:06', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n[screen_popular-services]\n[screen_popular-services_title]ПОПУЛЯРНЫЕ УСЛУГИ помощь[/screen_banner_title]\n[/screen_popular-services_title]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-17 07:12:06', '2025-11-17 04:12:06', '', 63, 'http://narcology.local/?p=111', 0, 'revision', '', 0),
(112, 1, '2025-11-17 07:13:08', '2025-11-17 04:13:08', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n[screen_popular-services]\n[screen_popular-services_title]ПОПУЛЯРНЫЕ УСЛУГИ помощь[/screen_banner_title]\n[/screen_popular-services]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-17 07:13:08', '2025-11-17 04:13:08', '', 63, 'http://narcology.local/?p=112', 0, 'revision', '', 0),
(113, 1, '2025-11-17 07:13:39', '2025-11-17 04:13:39', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n[screen_popular-services]\n[screen_popular-services_title]ПОПУЛЯРНЫЕ УСЛУГИ помощь[/screen_popular-services_title]\n[/screen_popular-services]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-17 07:13:39', '2025-11-17 04:13:39', '', 63, 'http://narcology.local/?p=113', 0, 'revision', '', 0),
(115, 1, '2025-11-17 07:14:39', '2025-11-17 04:14:39', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n[screen_popular-services]\n[screen_popular-services_title]Популярные услуги[/screen_popular-services_title]\n[/screen_popular-services]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-17 07:14:39', '2025-11-17 04:14:39', '', 63, 'http://narcology.local/?p=115', 0, 'revision', '', 0),
(116, 1, '2025-11-17 07:44:01', '2025-11-17 04:44:01', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n[screen_popular-services]\n[screen_popular-services_title]Популярные услуги[/screen_popular-services_title]\n[screen_popular-services_services-grid]\n\n[/screen_popular-services_services-grid]\n[/screen_popular-services]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-17 07:44:01', '2025-11-17 04:44:01', '', 63, 'http://narcology.local/?p=116', 0, 'revision', '', 0),
(117, 1, '2025-11-17 07:47:20', '2025-11-17 04:47:20', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n[screen_popular-services]\n[screen_popular-services_title]Популярные услуги[/screen_popular-services_title]\n[screen_popular-services_services-grid]\n[screen_popular-services_grid-media]/wp-content/themes/narcology/assets/images/header_icons/services-img.png[/screen_popular-services_grid-media]\n[/screen_popular-services_services-grid]\n[/screen_popular-services]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-17 07:47:20', '2025-11-17 04:47:20', '', 63, 'http://narcology.local/?p=117', 0, 'revision', '', 0),
(118, 1, '2025-11-17 07:58:27', '2025-11-17 04:58:27', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n\n[screen_popular-services]\n[screen_popular-services_title]Популярные услуги[/screen_popular-services_title]\n[screen_popular-services_services-grid]\n[screen_popular-services_grid-media]/wp-content/themes/narcology/assets/images/header_icons/services-img.png[/screen_popular-services_grid-media]\n[/screen_popular-services_services-grid]\n[screen_popular-services_blocks-info]\n\n\n[/screen_popular-services_blocks-info]\n[/screen_popular-services]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-17 07:58:27', '2025-11-17 04:58:27', '', 63, 'http://narcology.local/?p=118', 0, 'revision', '', 0),
(119, 1, '2025-11-17 09:55:38', '2025-11-17 06:55:38', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-17 09:55:38', '2025-11-17 06:55:38', '', 63, 'http://narcology.local/?p=119', 0, 'revision', '', 0),
(120, 1, '2025-11-17 11:30:47', '2025-11-17 08:30:47', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n\n[screen]\n[screen_title]ПОПУЛЯРНЫЕ УСЛУГИ[/screen_title]\n[screen_popular_services]\n[screen_popular_services_media]/wp-content/themes/narcology/assets/images/header_icons/services-img.png[/screen_popular_services_media]\n[screen_popular_services_blocks]\n[screen_popular_services_block]\n[screen_popular_services_block_header]\n[screen_popular_services_block_icon]/wp-content/themes/narcology/assets/images/header_icons/service-icon.svg[/screen_popular_services_block_icon]\n[screen_popular_services_block_title]Нужна быстрая помощь[/screen_popular_services_block_title]\n[/screen_popular_services_block_header]\n[screen_popular_services_group_title]Лечение алкоголизма в Донецке (ДНР)[/screen_popular_services_group_title]\n[screen_popular_services_list]\n[screen_popular_services_item]Нарколог на дом в Донецке (ДНР)|от 2 400 руб.[/screen_popular_services_item]\n[screen_popular_services_item]Срочный вывод из запоя|от 1 550 руб.[/screen_popular_services_item]\n[screen_popular_services_item]Капельница от запоя|от 1 900 руб.[/screen_popular_services_item]\n[/screen_popular_services_list]\n[/screen_popular_services_block]\n[screen_popular_services_block]\n[screen_popular_services_block_header]\n[screen_popular_services_block_icon]/wp-content/themes/narcology/assets/images/header_icons/service-icon.svg[/screen_popular_services_block_icon]\n[screen_popular_services_block_title]Нужно комплексное лечение[/screen_popular_services_block_title]\n[/screen_popular_services_block_header]\n[screen_popular_services_group_title]Наркомания[/screen_popular_services_group_title]\n[screen_popular_services_list]\n[screen_popular_services_item]УБОД|от 20 000 руб.[/screen_popular_services_item]\n[/screen_popular_services_list]\n[/screen_popular_services_block]\n[/screen_popular_services_blocks]\n[/screen_popular_services]\n[/screen]\n\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-17 11:30:47', '2025-11-17 08:30:47', '', 63, 'http://narcology.local/?p=120', 0, 'revision', '', 0),
(121, 1, '2025-11-17 11:51:03', '2025-11-17 08:51:03', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n\n[screen]\n[screen_title]ПОПУЛЯРНЫЕ УСЛУГИ[/screen_title]\n[screen_popular_services]\n[screen_popular_services_media]/wp-content/themes/narcology/assets/images/header_icons/services-img.png[/screen_popular_services_media]\n[screen_popular_services_blocks]\n[screen_popular_services_block]\n[screen_popular_services_block_header]\n[screen_popular_services_block_icon]/wp-content/themes/narcology/assets/images/header_icons/service-icon.svg[/screen_popular_services_block_icon]\n[screen_popular_services_block_title]Нужна быстрая помощь[/screen_popular_services_block_title]\n[/screen_popular_services_block_header]\n[screen_popular_services_group_title]Лечение алкоголизма в Донецке (ДНР)[/screen_popular_services_group_title]\n[screen_popular_services_list]\n[screen_popular_services_item]Нарколог на дом в Донецке (ДНР)|от 2 400 руб.[/screen_popular_services_item]\n[screen_popular_services_item]Срочный вывод из запоя|от 1 550 руб.[/screen_popular_services_item]\n[screen_popular_services_item]Капельница от запоя|от 1 900 руб.[/screen_popular_services_item]\n[/screen_popular_services_list]\n[/screen_popular_services_block]\n[screen_popular_services_block]\n[screen_popular_services_block_header]\n[screen_popular_services_block_icon]/wp-content/themes/narcology/assets/images/header_icons/service-icon.svg[/screen_popular_services_block_icon]\n[screen_popular_services_block_title]Нужно комплексное лечение[/screen_popular_services_block_title]\n[/screen_popular_services_block_header]\n[screen_popular_services_group_title]Наркомания[/screen_popular_services_group_title]\n[screen_popular_services_list]\n[screen_popular_services_item]УБОД|от 20 000 руб.[/screen_popular_services_item]\n[screen_popular_services_item]УБОД|от 20 000 руб.[/screen_popular_services_item]\n[/screen_popular_services_list]\n[/screen_popular_services_block]\n[/screen_popular_services_blocks]\n[/screen_popular_services]\n[/screen]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-17 11:51:03', '2025-11-17 08:51:03', '', 63, 'http://narcology.local/?p=121', 0, 'revision', '', 0),
(122, 1, '2025-11-17 12:12:33', '2025-11-17 09:12:33', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n\n[screen]\n[screen_title]ПОПУЛЯРНЫЕ УСЛУГИ[/screen_title]\n[screen_popular_services]\n[screen_popular_services_media]/wp-content/themes/narcology/assets/images/header_icons/services-img.png[/screen_popular_services_media]\n[screen_popular_services_blocks]\n[screen_popular_services_block]\n[screen_popular_services_block_header]\n[screen_popular_services_block_icon]/wp-content/themes/narcology/assets/images/header_icons/service-icon.svg[/screen_popular_services_block_icon]\n[screen_popular_services_block_title]Нужна быстрая помощь[/screen_popular_services_block_title]\n[/screen_popular_services_block_header]\n[screen_popular_services_group_title]Лечение алкоголизма в Донецке (ДНР)[/screen_popular_services_group_title]\n[screen_popular_services_list]\n[screen_popular_services_item]Нарколог на дом в Донецке (ДНР)|от 2 400 руб.[/screen_popular_services_item]\n[screen_popular_services_item]Срочный вывод из запоя|от 1 550 руб.[/screen_popular_services_item]\n[screen_popular_services_item]Капельница от запоя|от 1 900 руб.[/screen_popular_services_item]\n[/screen_popular_services_list]\n[/screen_popular_services_block]\n[screen_popular_services_block]\n[screen_popular_services_block_header]\n[screen_popular_services_block_icon]/wp-content/themes/narcology/assets/images/header_icons/service-icon.svg[/screen_popular_services_block_icon]\n[screen_popular_services_block_title]Нужно комплексное лечение[/screen_popular_services_block_title]\n[/screen_popular_services_block_header]\n[screen_popular_services_group_title]Наркомания[/screen_popular_services_group_title]\n[screen_popular_services_list]\n[screen_popular_services_item]УБОД|от 20 000 руб.[/screen_popular_services_item]\n[screen_popular_services_item]УБОД.[/screen_popular_services_item]\n[/screen_popular_services_list]\n[/screen_popular_services_block]\n[/screen_popular_services_blocks]\n[/screen_popular_services]\n[/screen]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-17 12:12:33', '2025-11-17 09:12:33', '', 63, 'http://narcology.local/?p=122', 0, 'revision', '', 0),
(123, 1, '2025-11-17 12:12:54', '2025-11-17 09:12:54', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n\n[screen]\n[screen_title]ПОПУЛЯРНЫЕ УСЛУГИ[/screen_title]\n[screen_popular_services]\n[screen_popular_services_media]/wp-content/themes/narcology/assets/images/header_icons/services-img.png[/screen_popular_services_media]\n[screen_popular_services_blocks]\n[screen_popular_services_block]\n[screen_popular_services_block_header]\n[screen_popular_services_block_icon]/wp-content/themes/narcology/assets/images/header_icons/service-icon.svg[/screen_popular_services_block_icon]\n[screen_popular_services_block_title]Нужна быстрая помощь[/screen_popular_services_block_title]\n[/screen_popular_services_block_header]\n[screen_popular_services_group_title]Лечение алкоголизма в Донецке (ДНР)[/screen_popular_services_group_title]\n[screen_popular_services_list]\n[screen_popular_services_item]Нарколог на дом в Донецке (ДНР)|от 2 400 руб.[/screen_popular_services_item]\n[screen_popular_services_item]Срочный вывод из запоя|от 1 550 руб.[/screen_popular_services_item]\n[screen_popular_services_item]Капельница от запоя|от 1 900 руб.[/screen_popular_services_item]\n[/screen_popular_services_list]\n[/screen_popular_services_block]\n[screen_popular_services_block]\n[screen_popular_services_block_header]\n[screen_popular_services_block_icon]/wp-content/themes/narcology/assets/images/header_icons/service-icon.svg[/screen_popular_services_block_icon]\n[screen_popular_services_block_title]Нужно комплексное лечение[/screen_popular_services_block_title]\n[/screen_popular_services_block_header]\n[screen_popular_services_group_title]Наркомания[/screen_popular_services_group_title]\n[screen_popular_services_list]\n[screen_popular_services_item]УБОД|от 20 000 руб.[/screen_popular_services_item]\n\n[/screen_popular_services_list]\n[/screen_popular_services_block]\n[/screen_popular_services_blocks]\n[/screen_popular_services]\n[/screen]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-17 12:12:54', '2025-11-17 09:12:54', '', 63, 'http://narcology.local/?p=123', 0, 'revision', '', 0),
(124, 1, '2025-11-17 12:37:05', '2025-11-17 09:37:05', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n\n[screen]\n[screen_title]ПОПУЛЯРНЫЕ УСЛУГИ[/screen_title]\n[screen_popular_services]\n[screen_popular_services_media]/wp-content/themes/narcology/assets/images/header_icons/services-img.png[/screen_popular_services_media]\n[screen_popular_services_blocks]\n[screen_popular_services_block]\n[screen_popular_services_block_header]\n[screen_popular_services_block_icon]/wp-content/themes/narcology/assets/images/header_icons/service-icon.svg[/screen_popular_services_block_icon]\n[screen_popular_services_block_title]Нужна быстрая помощь[/screen_popular_services_block_title]\n[/screen_popular_services_block_header]\n[screen_popular_services_group_title]Лечение алкоголизма в Донецке (ДНР)[/screen_popular_services_group_title]\n[screen_popular_services_list]\n[screen_popular_services_item]Нарколог на дом в Донецке (ДНР)|от 2 400 руб.[/screen_popular_services_item]\n[screen_popular_services_item]Срочный вывод из запоя|от 1 550 руб.[/screen_popular_services_item]\n[screen_popular_services_item]Капельница от запоя|от 1 900 руб.[/screen_popular_services_item]\n[/screen_popular_services_list]\n[/screen_popular_services_block]\n[screen_popular_services_block]\n[screen_popular_services_block_header]\n[screen_popular_services_block_icon]/wp-content/themes/narcology/assets/images/header_icons/service-icon.svg[/screen_popular_services_block_icon]\n[screen_popular_services_block_title]Нужно комплексное лечение[/screen_popular_services_block_title]\n[/screen_popular_services_block_header]\n[screen_popular_services_group_title]Наркомания[/screen_popular_services_group_title]\n[screen_popular_services_list]\n[screen_popular_services_item]УБОД|от 20 000 руб.[/screen_popular_services_item]\n[/screen_popular_services_list]\n[/screen_popular_services_block]\n[/screen_popular_services_blocks]\n[/screen_popular_services]\n[/screen]\n\n[screen]\n[screen_title_bg]Особенности лечения[/screen_title_bg]\n[screen_treatment_features]\n[screen_treatment_features_subtitle_wrapper]\n[screen_treatment_features_subtitle]Окажем помощь там, где вам будет удобнее[/screen_treatment_features_subtitle]\n[/screen_treatment_features_subtitle_wrapper]\n[screen_treatment_features_cards]\n[screen_treatment_features_card]\n[screen_treatment_features_card_icon]/wp-content/themes/narcology/assets/images/header_icons/treament-card-icon.svg[/screen_treatment_features_card_icon]\n[screen_treatment_features_card_title]На дому[/screen_treatment_features_card_title]\n[screen_treatment_features_card_list]\n[screen_treatment_features_card_item]Круглосуточная готовность к выезду.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Быстрое прибытие врача-нарколога.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Осмотр, диагностика больного.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Детоксикация организма зависимого.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Врач находится с пациентом 2–3 часа.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Психотерапевтическая беседа.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]<b>100% анонимность.</b>[/screen_treatment_features_card_item]\n[/screen_treatment_features_card_list]\n[screen_treatment_features_card_button]ХОЧУ ЛЕЧИТЬСЯ НА ДОМУ[/screen_treatment_features_card_button]\n[/screen_treatment_features_card]\n[screen_treatment_features_card]\n[screen_treatment_features_card_icon]/wp-content/themes/narcology/assets/images/header_icons/treament-card-icon.svg[/screen_treatment_features_card_icon]\n[screen_treatment_features_card_title]В стационаре[/screen_treatment_features_card_title]\n[screen_treatment_features_card_list]\n[screen_treatment_features_card_item]Полное обследование организма.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Корректировка лечения при необходимости.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Возможность закодироваться после детоксикации.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Профессиональная психотерапия.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Комплексный подход.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Одно, двух или трёхместные палаты.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]<b>100% анонимность.</b>[/screen_treatment_features_card_item]\n[/screen_treatment_features_card_list]\n[screen_treatment_features_card_button]ХОЧУ ЛЕЧИТЬСЯ В КЛИНИКЕ[/screen_treatment_features_card_button]\n[/screen_treatment_features_card]\n[/screen_treatment_features_cards]\n[/screen_treatment_features]\n[/screen]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-17 12:37:05', '2025-11-17 09:37:05', '', 63, 'http://narcology.local/?p=124', 0, 'revision', '', 0),
(125, 1, '2025-11-17 12:53:20', '2025-11-17 09:53:20', '<!-- wp:shortcode -->\n[screen_banner]\n[screen_banner_background]/wp-content/themes/narcology/assets/images/header_icons/Banner.png[/screen_banner_background]\n[screen_banner_title]Срочная наркологическая помощь[/screen_banner_title]\n[screen_banner_button]Получить консультацию[/screen_banner_button]\n[screen_banner_cards]\n[screen_banner_card]Анонимно[/screen_banner_card]\n[screen_banner_card]Круглосуточно[/screen_banner_card]\n[screen_banner_card]Быстро[/screen_banner_card]\n[/screen_banner_cards]\n[/screen_banner]\n\n[screen]\n[screen_title]ПОПУЛЯРНЫЕ УСЛУГИ[/screen_title]\n[screen_popular_services]\n[screen_popular_services_media]/wp-content/themes/narcology/assets/images/header_icons/services-img.png[/screen_popular_services_media]\n[screen_popular_services_blocks]\n[screen_popular_services_block]\n[screen_popular_services_block_header]\n[screen_popular_services_block_icon]/wp-content/themes/narcology/assets/images/header_icons/service-icon.svg[/screen_popular_services_block_icon]\n[screen_popular_services_block_title]Нужна быстрая помощь[/screen_popular_services_block_title]\n[/screen_popular_services_block_header]\n[screen_popular_services_group_title]Лечение алкоголизма в Донецке (ДНР)[/screen_popular_services_group_title]\n[screen_popular_services_list]\n[screen_popular_services_item]Нарколог на дом в Донецке (ДНР)|от 2 400 руб.[/screen_popular_services_item]\n[screen_popular_services_item]Срочный вывод из запоя|от 1 550 руб.[/screen_popular_services_item]\n[screen_popular_services_item]Капельница от запоя|от 1 900 руб.[/screen_popular_services_item]\n[/screen_popular_services_list]\n[/screen_popular_services_block]\n[screen_popular_services_block]\n[screen_popular_services_block_header]\n[screen_popular_services_block_icon]/wp-content/themes/narcology/assets/images/header_icons/service-icon.svg[/screen_popular_services_block_icon]\n[screen_popular_services_block_title]Нужно комплексное лечение[/screen_popular_services_block_title]\n[/screen_popular_services_block_header]\n[screen_popular_services_group_title]Наркомания[/screen_popular_services_group_title]\n[screen_popular_services_list]\n[screen_popular_services_item]УБОД|от 20 000 руб.[/screen_popular_services_item]\n[/screen_popular_services_list]\n[/screen_popular_services_block]\n[/screen_popular_services_blocks]\n[/screen_popular_services]\n[/screen]\n\n[screen]\n[screen_title_bg]Особенности лечения[/screen_title_bg]\n[screen_treatment_features]\n[screen_treatment_features_subtitle]Окажем помощь там, где вам будет удобнее[/screen_treatment_features_subtitle]\n[screen_treatment_features_cards]\n[screen_treatment_features_card]\n[screen_treatment_features_card_icon]/wp-content/themes/narcology/assets/images/header_icons/treament-card-icon.svg[/screen_treatment_features_card_icon]\n[screen_treatment_features_card_title]На дому[/screen_treatment_features_card_title]\n[screen_treatment_features_card_list]\n[screen_treatment_features_card_item]Круглосуточная готовность к выезду.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Быстрое прибытие врача-нарколога.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Осмотр, диагностика больного.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Детоксикация организма зависимого.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Врач находится с пациентом 2–3 часа.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Психотерапевтическая беседа.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]<b>100% анонимность.</b>[/screen_treatment_features_card_item]\n[/screen_treatment_features_card_list]\n[screen_treatment_features_card_button]ХОЧУ ЛЕЧИТЬСЯ НА ДОМУ[/screen_treatment_features_card_button]\n[/screen_treatment_features_card]\n[screen_treatment_features_card]\n[screen_treatment_features_card_icon]/wp-content/themes/narcology/assets/images/header_icons/treament-card-icon.svg[/screen_treatment_features_card_icon]\n[screen_treatment_features_card_title]В стационаре[/screen_treatment_features_card_title]\n[screen_treatment_features_card_list]\n[screen_treatment_features_card_item]Полное обследование организма.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Корректировка лечения при необходимости.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Возможность закодироваться после детоксикации.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Профессиональная психотерапия.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Комплексный подход.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]Одно, двух или трёхместные палаты.[/screen_treatment_features_card_item]\n[screen_treatment_features_card_item]<b>100% анонимность.</b>[/screen_treatment_features_card_item]\n[/screen_treatment_features_card_list]\n[screen_treatment_features_card_button]ХОЧУ ЛЕЧИТЬСЯ В КЛИНИКЕ[/screen_treatment_features_card_button]\n[/screen_treatment_features_card]\n[/screen_treatment_features_cards]\n[/screen_treatment_features]\n[/screen]\n<!-- /wp:shortcode -->', 'Главная', '', 'inherit', 'closed', 'closed', '', '63-revision-v1', '', '', '2025-11-17 12:53:20', '2025-11-17 09:53:20', '', 63, 'http://narcology.local/?p=125', 0, 'revision', '', 0);

-- --------------------------------------------------------

--
-- Структура таблицы `wp_termmeta`
--

CREATE TABLE `wp_termmeta` (
  `meta_id` bigint(20) UNSIGNED NOT NULL,
  `term_id` bigint(20) UNSIGNED NOT NULL DEFAULT '0',
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `wp_terms`
--

CREATE TABLE `wp_terms` (
  `term_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `slug` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `term_group` bigint(10) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Дамп данных таблицы `wp_terms`
--

INSERT INTO `wp_terms` (`term_id`, `name`, `slug`, `term_group`) VALUES
(1, 'Без рубрики', '%d0%b1%d0%b5%d0%b7-%d1%80%d1%83%d0%b1%d1%80%d0%b8%d0%ba%d0%b8', 0),
(2, 'narcology', 'narcology', 0),
(5, 'топ-меню', '%d1%82%d0%be%d0%bf-%d0%bc%d0%b5%d0%bd%d1%8e', 0),
(6, 'мидл-меню', '%d0%bc%d0%b8%d0%b4%d0%bb-%d0%bc%d0%b5%d0%bd%d1%8e', 0),
(7, 'меню-футера', '%d0%bc%d0%b5%d0%bd%d1%8e-%d1%84%d1%83%d1%82%d0%b5%d1%80%d0%b0', 0),
(8, 'Нижнее-меню-футера', '%d0%bd%d0%b8%d0%b6%d0%bd%d0%b5%d0%b5-%d0%bc%d0%b5%d0%bd%d1%8e-%d1%84%d1%83%d1%82%d0%b5%d1%80%d0%b0', 0);

-- --------------------------------------------------------

--
-- Структура таблицы `wp_term_relationships`
--

CREATE TABLE `wp_term_relationships` (
  `object_id` bigint(20) UNSIGNED NOT NULL DEFAULT '0',
  `term_taxonomy_id` bigint(20) UNSIGNED NOT NULL DEFAULT '0',
  `term_order` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Дамп данных таблицы `wp_term_relationships`
--

INSERT INTO `wp_term_relationships` (`object_id`, `term_taxonomy_id`, `term_order`) VALUES
(1, 1, 0),
(6, 2, 0),
(74, 5, 0),
(75, 5, 0),
(76, 5, 0),
(77, 5, 0),
(78, 8, 0),
(79, 8, 0),
(80, 8, 0),
(81, 8, 0),
(83, 6, 0),
(84, 6, 0),
(85, 6, 0),
(86, 6, 0),
(87, 6, 0),
(88, 7, 0),
(89, 7, 0),
(90, 7, 0),
(91, 7, 0),
(92, 7, 0),
(93, 7, 0),
(94, 7, 0),
(95, 7, 0);

-- --------------------------------------------------------

--
-- Структура таблицы `wp_term_taxonomy`
--

CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint(20) UNSIGNED NOT NULL,
  `term_id` bigint(20) UNSIGNED NOT NULL DEFAULT '0',
  `taxonomy` varchar(32) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `description` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `parent` bigint(20) UNSIGNED NOT NULL DEFAULT '0',
  `count` bigint(20) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Дамп данных таблицы `wp_term_taxonomy`
--

INSERT INTO `wp_term_taxonomy` (`term_taxonomy_id`, `term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES
(1, 1, 'category', '', 0, 1),
(2, 2, 'wp_theme', '', 0, 1),
(5, 5, 'nav_menu', '', 0, 4),
(6, 6, 'nav_menu', '', 0, 5),
(7, 7, 'nav_menu', '', 0, 8),
(8, 8, 'nav_menu', '', 0, 4);

-- --------------------------------------------------------

--
-- Структура таблицы `wp_usermeta`
--

CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT '0',
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Дамп данных таблицы `wp_usermeta`
--

INSERT INTO `wp_usermeta` (`umeta_id`, `user_id`, `meta_key`, `meta_value`) VALUES
(1, 1, 'nickname', 'admin'),
(2, 1, 'first_name', ''),
(3, 1, 'last_name', ''),
(4, 1, 'description', ''),
(5, 1, 'rich_editing', 'true'),
(6, 1, 'syntax_highlighting', 'true'),
(7, 1, 'comment_shortcuts', 'false'),
(8, 1, 'admin_color', 'fresh'),
(9, 1, 'use_ssl', '0'),
(10, 1, 'show_admin_bar_front', 'true'),
(11, 1, 'locale', ''),
(12, 1, 'wp_capabilities', 'a:1:{s:13:\"administrator\";b:1;}'),
(13, 1, 'wp_user_level', '10'),
(14, 1, 'dismissed_wp_pointers', ''),
(15, 1, 'show_welcome_panel', '1'),
(16, 1, 'session_tokens', 'a:1:{s:64:\"08633a818a2de839733b77e2730b8406d066cac52e32a92ac0443b6c1409e193\";a:4:{s:10:\"expiration\";i:1763603645;s:2:\"ip\";s:9:\"127.0.0.1\";s:2:\"ua\";s:111:\"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36\";s:5:\"login\";i:1763430845;}}'),
(17, 1, 'wp_dashboard_quick_press_last_post_id', '5'),
(18, 1, 'community-events-location', 'a:1:{s:2:\"ip\";s:9:\"127.0.0.0\";}'),
(19, 1, 'wp_persisted_preferences', 'a:3:{s:4:\"core\";a:1:{s:26:\"isComplementaryAreaVisible\";b:1;}s:14:\"core/edit-post\";a:1:{s:12:\"welcomeGuide\";b:0;}s:9:\"_modified\";s:24:\"2025-11-10T14:48:35.645Z\";}'),
(20, 1, 'managenav-menuscolumnshidden', 'a:5:{i:0;s:11:\"link-target\";i:1;s:11:\"css-classes\";i:2;s:3:\"xfn\";i:3;s:11:\"description\";i:4;s:15:\"title-attribute\";}'),
(21, 1, 'metaboxhidden_nav-menus', 'a:1:{i:0;s:12:\"add-post_tag\";}'),
(22, 1, 'nav_menu_recently_edited', '7');

-- --------------------------------------------------------

--
-- Структура таблицы `wp_users`
--

CREATE TABLE `wp_users` (
  `ID` bigint(20) UNSIGNED NOT NULL,
  `user_login` varchar(60) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_pass` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_nicename` varchar(50) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_email` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_url` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_status` int(11) NOT NULL DEFAULT '0',
  `display_name` varchar(250) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Дамп данных таблицы `wp_users`
--

INSERT INTO `wp_users` (`ID`, `user_login`, `user_pass`, `user_nicename`, `user_email`, `user_url`, `user_registered`, `user_activation_key`, `user_status`, `display_name`) VALUES
(1, 'admin', '$wp$2y$10$yy5oAhLZqBg.1ei6XksISO6wUJnZQLK3I1zFkmtOIUzwKwl.LKSo2', 'admin', 'igor050406@mail.ru', 'http://narcology.local', '2025-11-10 11:56:24', '', 0, 'admin');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `wp_commentmeta`
--
ALTER TABLE `wp_commentmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `comment_id` (`comment_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Индексы таблицы `wp_comments`
--
ALTER TABLE `wp_comments`
  ADD PRIMARY KEY (`comment_ID`),
  ADD KEY `comment_post_ID` (`comment_post_ID`),
  ADD KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  ADD KEY `comment_date_gmt` (`comment_date_gmt`),
  ADD KEY `comment_parent` (`comment_parent`),
  ADD KEY `comment_author_email` (`comment_author_email`(10));

--
-- Индексы таблицы `wp_links`
--
ALTER TABLE `wp_links`
  ADD PRIMARY KEY (`link_id`),
  ADD KEY `link_visible` (`link_visible`);

--
-- Индексы таблицы `wp_options`
--
ALTER TABLE `wp_options`
  ADD PRIMARY KEY (`option_id`),
  ADD UNIQUE KEY `option_name` (`option_name`),
  ADD KEY `autoload` (`autoload`);

--
-- Индексы таблицы `wp_postmeta`
--
ALTER TABLE `wp_postmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `post_id` (`post_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Индексы таблицы `wp_posts`
--
ALTER TABLE `wp_posts`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `post_name` (`post_name`(191)),
  ADD KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  ADD KEY `post_parent` (`post_parent`),
  ADD KEY `post_author` (`post_author`);

--
-- Индексы таблицы `wp_termmeta`
--
ALTER TABLE `wp_termmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `term_id` (`term_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Индексы таблицы `wp_terms`
--
ALTER TABLE `wp_terms`
  ADD PRIMARY KEY (`term_id`),
  ADD KEY `slug` (`slug`(191)),
  ADD KEY `name` (`name`(191));

--
-- Индексы таблицы `wp_term_relationships`
--
ALTER TABLE `wp_term_relationships`
  ADD PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  ADD KEY `term_taxonomy_id` (`term_taxonomy_id`);

--
-- Индексы таблицы `wp_term_taxonomy`
--
ALTER TABLE `wp_term_taxonomy`
  ADD PRIMARY KEY (`term_taxonomy_id`),
  ADD UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  ADD KEY `taxonomy` (`taxonomy`);

--
-- Индексы таблицы `wp_usermeta`
--
ALTER TABLE `wp_usermeta`
  ADD PRIMARY KEY (`umeta_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Индексы таблицы `wp_users`
--
ALTER TABLE `wp_users`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `user_login_key` (`user_login`),
  ADD KEY `user_nicename` (`user_nicename`),
  ADD KEY `user_email` (`user_email`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `wp_commentmeta`
--
ALTER TABLE `wp_commentmeta`
  MODIFY `meta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `wp_comments`
--
ALTER TABLE `wp_comments`
  MODIFY `comment_ID` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT для таблицы `wp_links`
--
ALTER TABLE `wp_links`
  MODIFY `link_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `wp_options`
--
ALTER TABLE `wp_options`
  MODIFY `option_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=587;

--
-- AUTO_INCREMENT для таблицы `wp_postmeta`
--
ALTER TABLE `wp_postmeta`
  MODIFY `meta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=484;

--
-- AUTO_INCREMENT для таблицы `wp_posts`
--
ALTER TABLE `wp_posts`
  MODIFY `ID` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=126;

--
-- AUTO_INCREMENT для таблицы `wp_termmeta`
--
ALTER TABLE `wp_termmeta`
  MODIFY `meta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `wp_terms`
--
ALTER TABLE `wp_terms`
  MODIFY `term_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT для таблицы `wp_term_taxonomy`
--
ALTER TABLE `wp_term_taxonomy`
  MODIFY `term_taxonomy_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT для таблицы `wp_usermeta`
--
ALTER TABLE `wp_usermeta`
  MODIFY `umeta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT для таблицы `wp_users`
--
ALTER TABLE `wp_users`
  MODIFY `ID` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

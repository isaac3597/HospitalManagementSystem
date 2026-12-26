<?php
session_start();
date_default_timezone_set('Africa/Nairobi');
const DB_HOST='localhost'; const DB_NAME='hospital_management'; const DB_USER='root'; const DB_PASS='';
function db(): PDO { static $pdo=null; if(!$pdo){$pdo=new PDO('mysql:host='.DB_HOST.';dbname='.DB_NAME.';charset=utf8mb4',DB_USER,DB_PASS,[PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC]);} return $pdo; }
function e($v){return htmlspecialchars((string)$v,ENT_QUOTES,'UTF-8');}
function url($p=''){return 'index.php'.($p?'?page='.urlencode($p):'');}
function go($p){header('Location: '.url($p));exit;}
function logged_in(){return isset($_SESSION['user']);}
function require_login(){if(!logged_in())go('login');}
function flash($m=null){if($m!==null){$_SESSION['flash']=$m;return;} $x=$_SESSION['flash']??'';unset($_SESSION['flash']);return $x;}
function csrf(){if(empty($_SESSION['csrf']))$_SESSION['csrf']=bin2hex(random_bytes(32));return $_SESSION['csrf'];}
function verify_csrf(){if(!hash_equals($_SESSION['csrf']??'',$_POST['csrf']??'')){http_response_code(419);exit('Invalid request token. Refresh and try again.');}}

<?php
session_start();
$_SESSION["user_id"] = 1;   // John Smith from the sample data
header("Location: ../profile.html");
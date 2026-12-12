<?php
/**
 * English dictionary loader.
 * Merges every partial in app/Languages/en/*.php.
 */
$map = [];
foreach (glob(__DIR__ . '/en/*.php') ?: [] as $partial) {
    $part = require $partial;
    if (is_array($part)) {
        $map = array_replace($map, $part);
    }
}
return $map;

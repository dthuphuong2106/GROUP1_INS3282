<?php
/**
 * Vietnamese dictionary loader.
 * Merges every partial in app/Languages/vi/*.php.
 * Missing keys fall back to the English dictionary (see translation_map()).
 */
$map = [];
foreach (glob(__DIR__ . '/vi/*.php') ?: [] as $partial) {
    $part = require $partial;
    if (is_array($part)) {
        $map = array_replace($map, $part);
    }
}
return $map;

-- One row per map with a mart clerk, built from the ROM-extracted item_locations seed
-- (source_type = 'mart'). Replaces map-name matching on '_MART' (which also hits
-- elevators, roofs and non-shop floors, and misses INDIGO_PLATEAU_LOBBY) and the
-- hardcoded Poke Ball price. Issue #19, item 6.
SELECT
    map AS map_name,
    COUNT(*) AS item_count,
    BOOL_OR(item_const = 'POKE_BALL') AS sells_pokeballs,
    MAX(CASE WHEN item_const = 'POKE_BALL' THEN CAST(price AS INTEGER) END) AS poke_ball_price
FROM {{ ref('stg_item_locations') }}
WHERE source_type = 'mart'
GROUP BY map

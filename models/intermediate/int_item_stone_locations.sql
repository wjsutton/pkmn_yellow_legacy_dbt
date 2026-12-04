-- Evolution stone locations enriched with game progression order.
-- Moved out of staging (issue #19) so staging stays 1:1 with seeds.
SELECT
    s.id,
    s.stone_type,
    s.map,
    s.quantity,
    s.source_type,
    r.game_order,
    r.next_gym
FROM {{ ref('stg_item_stone_locations') }} s
LEFT JOIN {{ ref('stg_game_route_order') }} r
    ON s.map = r.map

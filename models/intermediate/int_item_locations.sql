-- Every item source (marts, vending machines, prizes, item balls, hidden items, gifts)
-- enriched with game progression order. Moved out of staging (issue #19) so staging
-- stays 1:1 with seeds.
SELECT
    l.id,
    l.map,
    l.item_const,
    l.source_type,
    l.x,
    l.y,
    l.quantity,
    l.price,
    l.currency,
    l.notes,
    r.game_order,
    r.next_gym
FROM {{ ref('stg_item_locations') }} l
LEFT JOIN {{ ref('stg_game_route_order') }} r
    ON l.map = r.map

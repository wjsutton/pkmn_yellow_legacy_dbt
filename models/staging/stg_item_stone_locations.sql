SELECT
    {{ dbt_utils.generate_surrogate_key(['stone_type', 'map', 'source_type']) }} as id,
    stone_type,
    map,
    quantity,
    source_type
FROM {{ ref('item_stone_locations') }}

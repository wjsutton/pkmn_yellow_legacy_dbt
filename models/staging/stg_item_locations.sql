SELECT
    {{ dbt_utils.generate_surrogate_key(['map', 'item_const', 'source_type', 'x', 'y', 'quantity', 'notes']) }} as id,
    map,
    item_const,
    source_type,
    x,
    y,
    quantity,
    price,
    currency,
    notes
FROM {{ ref('item_locations') }}

WITH source_data AS (
    SELECT
        customer_id,
        CONCAT(first_name, ' ', last_name) as customer_name,
        email as email_address,
        address as billing_address
    -- FIX: Use the dbt source macro now that it is defined in YAML
    FROM {{ source('raw', 'customer') }} 
)
SELECT 
    * 
FROM source_data;
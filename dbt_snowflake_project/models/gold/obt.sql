{% set configs = [
    {
        "table": "AIRBNB.SILVER.SILVER_BOOKINGS",
        "columns": "SILVER_bookings.*",
        "alias": "SILVER_bookings"
    },
    {
        "table": "AIRBNB.SILVER.SILVER_LISTINGS",
        "columns": "SILVER_listings.HOST_ID,
                     SILVER_listings.PROPERTY_TYPE,
                     SILVER_listings.ROOM_TYPE,
                     SILVER_listings.CITY,
                     SILVER_listings.COUNTRY,
                     SILVER_listings.ACCOMMODATES,
                     SILVER_listings.BATHROOMS,
                     SILVER_listings.PRICE_PER_NIGHT,
                     SILVER_listings.PRICE_PER_NIGHT_TAG",
                    
        "alias": "SILVER_listings",
        "join_condition": "SILVER_bookings.LISTING_ID = SILVER_listings.LISTING_ID"
    },
    {
        "table": "AIRBNB.SILVER.SILVER_HOSTS",
        "columns": "SILVER_hosts.HOST_NAME,
                     SILVER_hosts.HOST_SINCE,
                     SILVER_hosts.RESPONSE_RATE,
                     SILVER_hosts.RESPONSE_RATE_QUALITY,
                     SILVER_hosts.IS_SUPERHOST",
                    
        "alias": "SILVER_hosts",
        "join_condition": "SILVER_listings.HOST_ID = SILVER_hosts.HOST_ID"
    }
] %}

SELECT
    {% for config in configs %}
        {{ config["columns"] }}{% if not loop.last %},{% endif %}
    {% endfor %}

FROM
    {{ configs[0]["table"] }} AS {{ configs[0]["alias"] }}

{% for config in configs[1:] %}
LEFT JOIN {{ config["table"] }} AS {{ config["alias"] }}
    ON {{ config["join_condition"] }}
{% endfor %}



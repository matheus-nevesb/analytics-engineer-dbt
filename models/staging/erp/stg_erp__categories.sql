with 

source as (

    select * from {{ source('erp', 'categories') }}

),

renamed as (

    select
        cast(id as int) as category_pk
        , cast(categoryname as varchar) as category_name
        , cast(description as varchar) as category_description

    from source

)

select * from renamed

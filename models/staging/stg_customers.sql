# La CTE source récupère toutes les colonnes de la table brute raw_customers. Cela centralise l'accès aux données brutes, simplifiant ainsi les futures références.
with source as (
    select * from {{ source('my_dbt_db', 'raw_customers') }}
),
renamed as (
    select
        id as customer_id,
        name as customer_name
    from source
)
select * from renamed
# La CTE renamed applique une transformation en renommant les colonnes pour les rendre plus descriptives. Cette étape est importante pour préparer les données à des transformations ou analyses ultérieures.
# La requête finale sélectionne toutes les colonnes de la CTE renamed, offrant une approche modulaire pour appliquer des transformations intermédiaires tout en conservant un modèle final clair et simple.
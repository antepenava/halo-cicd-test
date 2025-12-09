create or replace force editionable view interface_datamart.vw_whodd_b_countries (
    whodd_b_countries_id,
    whodd_b_version_id,
    country_code,
    country_name,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_b_countries_id,
        src.whodd_b_version_id,
        src.country_code,
        src.country_name,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_b_countries src;


-- sqlcl_snapshot {"hash":"33bd017b7648fc9ee84e6d5b36105a94b0561d87","type":"VIEW","name":"VW_WHODD_B_COUNTRIES","schemaName":"INTERFACE_DATAMART","sxml":""}
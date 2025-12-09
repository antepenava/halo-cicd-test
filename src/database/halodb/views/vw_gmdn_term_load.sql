create or replace force editionable view halodb.vw_gmdn_term_load (
    term_code,
    term_name,
    term_definition,
    term_status,
    term_is_ivd,
    created_date,
    modified_date,
    obsoleted_date
) as
    select
        term_code,
        term_name,
        term_definition,
        term_status,
        term_is_ivd,
        created_date,
        modified_date,
        obsoleted_date
    from
        halodb.gmdn_term_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"28ebd871ca24f1e9c0894b4966deb7b2fc29288b","type":"VIEW","name":"VW_GMDN_TERM_LOAD","schemaName":"HALODB","sxml":""}
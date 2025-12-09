create or replace force editionable view interface_datamart.vw_gmdn_term (
    gmdn_term_id,
    gmdn_code,
    gmdn_name,
    gmdn_definition,
    gmdn_term_is_ivd,
    gmdn_term_is_ivd_decode,
    deprecated_flag,
    deprecated_flag_decode,
    created_date,
    modified_date,
    nullified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.gmdn_term_id,
        src.gmdn_code,
        src.gmdn_name,
        src.gmdn_definition,
        src.gmdn_term_is_ivd,
        decode(src.gmdn_term_is_ivd, 1, 'Yes', 'No') as gmdn_term_is_ivd_decode,
        src.deprecated_flag,
        decode(src.deprecated_flag, 1, 'Yes', 'No')  as deprecated_flag_decode,
        src.created_date,
        src.modified_date,
        src.nullified_date,
        src.last_modified_date,
        src.rowid                                    as source_rowid
    from
        halodb.vw_gmdn_term src;


-- sqlcl_snapshot {"hash":"7e3a8ecc11db2be82e8634afa7078b8101ddfa9f","type":"VIEW","name":"VW_GMDN_TERM","schemaName":"INTERFACE_DATAMART","sxml":""}
-- liquibase formatted sql
-- changeset HALODB:1764329886417 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gmdn_term.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gmdn_term.sql:null:032a0f188cacfb55f81ddfb61776ed989d2b2409:create

create or replace force editionable view halodb.vw_gmdn_term (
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
    last_modified_date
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
        src.last_modified_date
    from
        halodb.gmdn_term src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


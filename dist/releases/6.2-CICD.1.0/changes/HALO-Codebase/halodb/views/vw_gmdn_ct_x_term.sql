-- liquibase formatted sql
-- changeset HALODB:1764329886129 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gmdn_ct_x_term.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gmdn_ct_x_term.sql:null:21303877d000adbdca4e67c31e6a6729eb31c411:create

create or replace force editionable view halodb.vw_gmdn_ct_x_term (
    gmdn_ct_x_term_id,
    gmdn_ct_code,
    gmdn_code,
    created_date,
    nullified_date,
    last_modified_date
) as
    select
        src.gmdn_ct_x_term_id,
        src.gmdn_ct_code,
        src.gmdn_code,
        src.created_date,
        src.nullified_date,
        src.last_modified_date
    from
        halodb.gmdn_ct_x_term src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


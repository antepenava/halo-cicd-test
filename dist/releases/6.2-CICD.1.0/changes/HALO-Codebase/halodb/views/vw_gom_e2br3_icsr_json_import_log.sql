-- liquibase formatted sql
-- changeset HALODB:1764329898238 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_icsr_json_import_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_icsr_json_import_log.sql:null:7074581c6af8fddf52cd30706235ad9c4bb271bd:create

create or replace force editionable view halodb.vw_gom_e2br3_icsr_json_import_log (
    record_date,
    type,
    module,
    data,
    entertprise_id,
    entity_id
) as
    select
        record_date,
        type,
        module,
        data,
        entertprise_id,
        src.entity_id
    from
        halodb.gom_e2br3_icsr_json_import_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


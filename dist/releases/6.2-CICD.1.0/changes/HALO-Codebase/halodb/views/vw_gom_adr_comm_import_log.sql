-- liquibase formatted sql
-- changeset HALODB:1764329886982 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_adr_comm_import_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_adr_comm_import_log.sql:null:97d389ab5afa30bc8723407548b5e2f64d3db882:create

create or replace force editionable view halodb.vw_gom_adr_comm_import_log (
    gom_adr_comm_import_log_id,
    batch_id,
    adr_number,
    adr_version,
    master_id,
    revision,
    import_status,
    error_message,
    version_json,
    doc_json,
    import_date,
    entity_id
) as
    select
        src.gom_adr_comm_import_log_id,
        src.batch_id,
        src.adr_number,
        src.adr_version,
        src.master_id,
        src.revision,
        src.import_status,
        src.error_message,
        src.version_json,
        src.doc_json,
        src.import_date,
        src.entity_id
    from
        halodb.gom_adr_comm_import_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


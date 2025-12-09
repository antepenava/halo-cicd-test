-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329954756 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_test_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_test_delete_log.sql:null:3abb309661d12514bc298d44a305f5e7a4803bf2:create

create or replace force editionable view interface_datamart.vw_adr_test_delete_log (
    pk,
    adr_test_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_f_r_id as adr_test_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_f_r_delete_log src;


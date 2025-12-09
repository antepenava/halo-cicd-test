-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329984860 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_initial_reporter_info_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_initial_reporter_info_delete_log.sql:null:f40d072cfcb425081073f0ea3afd6730b7ec71ff:create

create or replace force editionable view interface_datamart.vw_mir_initial_reporter_info_delete_log (
    pk,
    mir_initial_reporter_info_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_initial_reporter_info_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_initial_reporter_info_delete_log src;


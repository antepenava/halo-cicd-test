-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329967992 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_study_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_study_delete_log.sql:null:56d809bc00d6aca10a6b3695300cd1d7c919b0c3:create

create or replace force editionable view interface_datamart.vw_gom_study_delete_log (
    pk,
    gom_study_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_study_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_study_delete_log src;


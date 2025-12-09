-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329964804 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_orgentity_x_study_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_orgentity_x_study_delete_log.sql:null:edffea83bc6d920d7fcf784d24faca04b8ff162b:create

create or replace force editionable view interface_datamart.vw_gom_orgentity_x_study_delete_log (
    pk,
    gom_orgentity_x_study_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_orgentity_x_study_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_orgentity_x_study_delete_log src;


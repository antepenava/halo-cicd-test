-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329979998 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_pt_gender_specific_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_pt_gender_specific_delete_log.sql:null:97a4f8c5517d247eafd27bc85212a70e07a92b51:create

create or replace force editionable view interface_datamart.vw_meddra_pt_gender_specific_delete_log (
    pk,
    meddra_pt_gender_specific_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_pt_gender_specific_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_pt_gender_specific_delete_log src;


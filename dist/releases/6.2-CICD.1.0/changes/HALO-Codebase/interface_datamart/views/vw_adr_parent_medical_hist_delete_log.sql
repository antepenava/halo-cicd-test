-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329951273 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_parent_medical_hist_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_parent_medical_hist_delete_log.sql:null:00bd6fded4ac5c16119f568bbc5f526997d060de:create

create or replace force editionable view interface_datamart.vw_adr_parent_medical_hist_delete_log (
    pk,
    adr_parent_medical_hist_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_10_7_1_r_id as adr_parent_medical_hist_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_d_10_7_1_r_delete_log src;


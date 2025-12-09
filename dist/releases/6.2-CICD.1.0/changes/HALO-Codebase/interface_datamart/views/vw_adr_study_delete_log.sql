-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329954453 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_study_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_study_delete_log.sql:null:880f9c4df6f0391f33c4c45699d10c6f8579d1e2:create

create or replace force editionable view interface_datamart.vw_adr_study_delete_log (
    pk,
    adr_study_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_c_5_1_r_id as adr_study_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_c_5_1_r_delete_log src;


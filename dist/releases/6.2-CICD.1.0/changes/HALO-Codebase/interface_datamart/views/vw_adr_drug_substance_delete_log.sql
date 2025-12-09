-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329950156 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_drug_substance_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_drug_substance_delete_log.sql:null:806032598dfc5fd2150db45c832485213081594c:create

create or replace force editionable view interface_datamart.vw_adr_drug_substance_delete_log (
    pk,
    adr_drug_substance_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_g_k_2_3_r_id as adr_drug_substance_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_g_k_2_3_r_delete_log src;


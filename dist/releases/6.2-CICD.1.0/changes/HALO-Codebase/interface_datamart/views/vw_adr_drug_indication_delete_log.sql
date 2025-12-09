-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329950010 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_drug_indication_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_drug_indication_delete_log.sql:null:bcbaf5cb3400eb84208516ab408ef2fc91ba57da:create

create or replace force editionable view interface_datamart.vw_adr_drug_indication_delete_log (
    pk,
    adr_drug_indication_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_g_k_7_r_id as adr_drug_indication_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_g_k_7_r_delete_log src;


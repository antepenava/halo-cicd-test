-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329949888 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_drug_event_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_drug_event_delete_log.sql:null:f1e733e988d6cac54e4c7dbd1a29d054ad08e1c2:create

create or replace force editionable view interface_datamart.vw_adr_drug_event_delete_log (
    pk,
    adr_drug_event_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_g_k_9_i_id as adr_drug_event_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_g_k_9_i_delete_log src;


-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329951501 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_parent_past_drug_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_parent_past_drug_delete_log.sql:null:f7106930d14deebcd730c58462250e508f7da132:create

create or replace force editionable view interface_datamart.vw_adr_parent_past_drug_delete_log (
    pk,
    adr_parent_past_drug_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_10_8_r_id as adr_parent_past_drug_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_d_10_8_r_delete_log src;


-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329978917 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_hlgt_hlt_comp_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_hlgt_hlt_comp_delete_log.sql:null:cd76389db54b63325bc4bd414548a4d6381a273a:create

create or replace force editionable view interface_datamart.vw_meddra_hlgt_hlt_comp_delete_log (
    pk,
    meddra_hlgt_hlt_comp_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_hlgt_hlt_comp_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_hlgt_hlt_comp_delete_log src;


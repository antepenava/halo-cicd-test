-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329980299 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_seq_hlgt_hlt_comp.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_seq_hlgt_hlt_comp.sql:null:67a6cc6c63a44f203811fad89b3fd7d68540285f:create

create or replace force editionable view interface_datamart.vw_meddra_seq_hlgt_hlt_comp (
    meddra_seq_hlgt_hlt_comp_id,
    meddra_version,
    language_code,
    h_h_version_date,
    h_h_action_code,
    h_h_mod_fld_num,
    hlgt_code,
    hlt_code,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_seq_hlgt_hlt_comp_id,
        src.meddra_version,
        src.language_code,
        src.h_h_version_date,
        src.h_h_action_code,
        src.h_h_mod_fld_num,
        src.hlgt_code,
        src.hlt_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_seq_hlgt_hlt_comp src;


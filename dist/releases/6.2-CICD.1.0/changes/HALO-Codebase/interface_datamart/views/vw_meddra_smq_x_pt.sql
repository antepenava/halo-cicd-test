-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329981715 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_smq_x_pt.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_smq_x_pt.sql:null:9c2f7b6733370c16f913535f1dc7679c844ceb8d:create

create or replace force editionable view interface_datamart.vw_meddra_smq_x_pt (
    meddra_smq_x_pt_id,
    smq_id,
    pt_code,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_smq_x_pt_id,
        src.smq_id,
        src.pt_code,
   --SRC.COMMENT_SMQ_X_PT,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_smq_x_pt src;


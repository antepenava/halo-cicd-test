-- liquibase formatted sql
-- changeset HALODB:1764329925422 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_smq_x_pt.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_smq_x_pt.sql:null:493d6f88abed6a5b3544adab427500b86f31a662:create

create or replace force editionable view halodb.vw_meddra_smq_x_pt (
    meddra_smq_x_pt_id,
    smq_id,
    pt_code,
    last_modified_date
) as
    select
        src.meddra_smq_x_pt_id,
        src.smq_id,
        src.pt_code,
   --SRC.COMMENT_SMQ_X_PT,
        src.last_modified_date
    from
        halodb.meddra_smq_x_pt src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


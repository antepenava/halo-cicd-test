-- liquibase formatted sql
-- changeset HALODB:1764329198207 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_hlgt_comp_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_hlgt_comp_mv_lang.sql:null:364fa3d9e35ed56f8a0aa08e3e06df2ed6270027:create

create index halodb.idx_meddra_soc_hlgt_comp_mv_lang on
    halodb.meddra_soc_hlgt_comp (
        meddra_version,
        language_code
    );


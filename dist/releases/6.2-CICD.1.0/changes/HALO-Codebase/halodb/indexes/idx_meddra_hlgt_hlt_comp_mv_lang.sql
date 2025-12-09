-- liquibase formatted sql
-- changeset HALODB:1764329180576 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_hlt_comp_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_hlt_comp_mv_lang.sql:null:b1122005f83cd313a54859388ab1708dee91abf9:create

create index halodb.idx_meddra_hlgt_hlt_comp_mv_lang on
    halodb.meddra_hlgt_hlt_comp (
        meddra_version,
        language_code
    );


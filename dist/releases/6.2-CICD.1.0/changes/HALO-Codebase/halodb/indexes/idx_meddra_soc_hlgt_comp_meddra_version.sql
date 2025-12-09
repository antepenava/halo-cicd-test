-- liquibase formatted sql
-- changeset HALODB:1764329198151 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_hlgt_comp_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_hlgt_comp_meddra_version.sql:null:522cfbf56c4f3085851dad27ecb629d5c278d883:create

create index halodb.idx_meddra_soc_hlgt_comp_meddra_version on
    halodb.meddra_soc_hlgt_comp (
        meddra_version
    );


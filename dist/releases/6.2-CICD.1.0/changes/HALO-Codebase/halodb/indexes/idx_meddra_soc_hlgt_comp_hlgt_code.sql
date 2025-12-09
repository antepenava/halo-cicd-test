-- liquibase formatted sql
-- changeset HALODB:1764329197942 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_hlgt_comp_hlgt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_hlgt_comp_hlgt_code.sql:null:1fc3ea2795934473925673077d3af5b42c826a56:create

create index halodb.idx_meddra_soc_hlgt_comp_hlgt_code on
    halodb.meddra_soc_hlgt_comp (
        hlgt_code
    );


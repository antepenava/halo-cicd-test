-- liquibase formatted sql
-- changeset HALODB:1764329197992 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_hlgt_comp_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_hlgt_comp_language_code.sql:null:15f68f1c2a1d24e1ea6c26b149581e6ad0bc152d:create

create index halodb.idx_meddra_soc_hlgt_comp_language_code on
    halodb.meddra_soc_hlgt_comp (
        language_code
    );


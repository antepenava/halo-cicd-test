-- liquibase formatted sql
-- changeset HALODB:1764329198505 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_hlgt_comp_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_hlgt_comp_soc_code.sql:null:05e5c36815a40e1d09136bd6d09f9ddc40ce5a09:create

create index halodb.idx_meddra_soc_hlgt_comp_soc_code on
    halodb.meddra_soc_hlgt_comp (
        soc_code
    );


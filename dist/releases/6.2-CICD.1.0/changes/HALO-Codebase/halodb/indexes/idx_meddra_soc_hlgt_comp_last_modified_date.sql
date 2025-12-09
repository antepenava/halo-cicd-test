-- liquibase formatted sql
-- changeset HALODB:1764329198098 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_hlgt_comp_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_hlgt_comp_last_modified_date.sql:null:8e4493c562ad5d5b3772830c2075efde4c4d7ac0:create

create index halodb.idx_meddra_soc_hlgt_comp_last_modified_date on
    halodb.meddra_soc_hlgt_comp (
        last_modified_date
    );


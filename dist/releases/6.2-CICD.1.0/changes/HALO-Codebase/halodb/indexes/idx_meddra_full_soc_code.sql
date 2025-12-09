-- liquibase formatted sql
-- changeset HALODB:1764329177510 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_soc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_soc_code.sql:null:f1d60dd830346bb75e0a17b23eaaf2a9d67baf59:create

create index halodb.idx_meddra_full_soc_code on
    halodb.meddra_full (
        soc_code
    );


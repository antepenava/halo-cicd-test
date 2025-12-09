-- liquibase formatted sql
-- changeset HALODB:1764329199128 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_soc_term_soc_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_soc_term_soc_name.sql:null:f143f16c30612f2f55b65683d23df0542c333960:create

create index halodb.idx_meddra_soc_term_soc_name on
    halodb.meddra_soc_term (
        soc_name
    );


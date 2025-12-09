-- liquibase formatted sql
-- changeset HALODB:1764329196771 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_smq_algorithm.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_smq_algorithm.sql:null:a0a1685cc2723f099145f2bdc195032f0ea9305a:create

create index halodb.idx_meddra_smq_list_smq_algorithm on
    halodb.meddra_smq_list (
        smq_algorithm
    );


-- liquibase formatted sql
-- changeset HALODB:1764329196606 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_meddra_version.sql:null:3ee169cfaffd2032e0478112196045dee4c1ac4a:create

create index halodb.idx_meddra_smq_list_meddra_version on
    halodb.meddra_smq_list (
        meddra_version
    );


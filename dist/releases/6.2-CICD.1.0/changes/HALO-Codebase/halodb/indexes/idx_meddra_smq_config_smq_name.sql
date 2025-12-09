-- liquibase formatted sql
-- changeset HALODB:1764329195131 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_config_smq_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_config_smq_name.sql:null:8848b3e0126c7d1df4a9a5a0070c31d1aebf4b20:create

create index halodb.idx_meddra_smq_config_smq_name on
    halodb.meddra_smq_config (
        smq_name
    );


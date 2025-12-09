-- liquibase formatted sql
-- changeset HALODB:1764329195076 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_config_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_config_last_modified_date.sql:null:379ffba127384af3d4c57f3f170c5e891ad5a02b:create

create index halodb.idx_meddra_smq_config_last_modified_date on
    halodb.meddra_smq_config (
        last_modified_date
    );


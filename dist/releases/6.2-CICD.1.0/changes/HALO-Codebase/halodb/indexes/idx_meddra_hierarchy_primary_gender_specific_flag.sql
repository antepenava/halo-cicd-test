-- liquibase formatted sql
-- changeset HALODB:1764329178743 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_primary_gender_specific_flag.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_primary_gender_specific_flag.sql:null:332a8205c76735ad4d48fd2df55bd82913b6c5d7:create

create index halodb.idx_meddra_hierarchy_primary_gender_specific_flag on
    halodb.meddra_hierarchy (
        gender_specific_flag
    );


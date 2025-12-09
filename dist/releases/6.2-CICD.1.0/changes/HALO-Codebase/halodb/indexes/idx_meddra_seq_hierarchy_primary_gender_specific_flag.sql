-- liquibase formatted sql
-- changeset HALODB:1764329186700 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hierarchy_primary_gender_specific_flag.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hierarchy_primary_gender_specific_flag.sql:null:c90b540a3311ddaf022ed2695edd4e57c641a940:create

create index halodb.idx_meddra_seq_hierarchy_primary_gender_specific_flag on
    halodb.meddra_seq_hierarchy (
        gender_specific_flag
    );


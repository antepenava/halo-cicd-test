-- liquibase formatted sql
-- changeset HALODB:1764329184755 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pt_gender_specific_gender_specific_flag.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pt_gender_specific_gender_specific_flag.sql:null:06aee5746f86cd836176f93fc9ae8d17a2084db5:create

create index halodb.idx_meddra_pt_gender_specific_gender_specific_flag on
    halodb.meddra_pt_gender_specific (
        gender_specific_flag
    );


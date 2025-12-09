-- liquibase formatted sql
-- changeset HALODB:1764329184937 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pt_gender_specific_pt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pt_gender_specific_pt_name.sql:null:d20890268b486ba60f26c4a1949fd2929845e4f1:create

create index halodb.idx_meddra_pt_gender_specific_pt_name on
    halodb.meddra_pt_gender_specific (
        pt_name
    );


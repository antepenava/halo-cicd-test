-- liquibase formatted sql
-- changeset HALODB:1764329184821 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pt_gender_specific_pt_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pt_gender_specific_pt_code.sql:null:b7a8af8041011a353e8021bdd91adebdb4247c3c:create

create index halodb.idx_meddra_pt_gender_specific_pt_code on
    halodb.meddra_pt_gender_specific (
        pt_code
    );


-- liquibase formatted sql
-- changeset HALODB:1764329185009 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pt_gender_specific_pt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pt_gender_specific_pt_name_u.sql:null:61f86ea202cdfe2017b873f2371d80b427b534ac:create

create index halodb.idx_meddra_pt_gender_specific_pt_name_u on
    halodb.meddra_pt_gender_specific ( upper(pt_name) );


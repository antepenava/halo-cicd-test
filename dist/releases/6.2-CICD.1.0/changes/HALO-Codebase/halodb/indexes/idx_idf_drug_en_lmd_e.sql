-- liquibase formatted sql
-- changeset HALODB:1764329167575 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_en_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_en_lmd_e.sql:null:495ccf1f32a3331be1218ef3d4ffb58928c6a64b:create

create index halodb.idx_idf_drug_en_lmd_e on
    halodb.idf_drug_en (
        last_modified_date,
        entity_id
    );


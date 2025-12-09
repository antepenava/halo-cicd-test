-- liquibase formatted sql
-- changeset HALODB:1764329257137 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_ing_drn_sn1_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_ing_drn_sn1_ver_e.sql:null:3e81647183f6e921730dbe292f8908a9aae4bead:create

create index halodb.idx_whodd_b_ing_drn_sn1_ver_e on
    halodb.whodd_b_ingredients (
        drug_record_number,
        seq_num1,
        whodd_b_version_id,
        entity_id
    );


-- liquibase formatted sql
-- changeset HALODB:1764329257081 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_ing_drn_sn12_cas_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_ing_drn_sn12_cas_ver_e.sql:null:fc4d6a208441bb3828da77812eaaa2a1ed47a3fe:create

create unique index halodb.idx_whodd_b_ing_drn_sn12_cas_ver_e on
    halodb.whodd_b_ingredients (
        drug_record_number,
        seq_num1,
        seq_num2,
        cas_number,
        whodd_b_version_id,
        entity_id
    );


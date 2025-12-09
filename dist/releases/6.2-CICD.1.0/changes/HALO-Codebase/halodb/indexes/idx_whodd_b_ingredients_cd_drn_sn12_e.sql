-- liquibase formatted sql
-- changeset HALODB:1764329257415 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_ingredients_cd_drn_sn12_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_ingredients_cd_drn_sn12_e.sql:null:7b105a3f5432fcf5aec2dbf137719d4814133df1:create

create index halodb.idx_whodd_b_ingredients_cd_drn_sn12_e on
    halodb.whodd_b_ingredients_cd (
        drug_record_number,
        seq_num1,
        seq_num2,
        entity_id
    );


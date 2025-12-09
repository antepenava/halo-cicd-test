-- liquibase formatted sql
-- changeset HALODB:1764329254312 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_text_cd_atc_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_text_cd_atc_code_e.sql:null:5116e2d4c43b8ce88ee2cfe8f4c8bfa5463cb333:create

create index halodb.idx_whodd_b_atc_text_cd_atc_code_e on
    halodb.whodd_b_atc_text_cd (
        atc_code,
        entity_id
    );


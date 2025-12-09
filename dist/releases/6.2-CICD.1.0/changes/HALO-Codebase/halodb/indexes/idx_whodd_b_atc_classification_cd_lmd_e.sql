-- liquibase formatted sql
-- changeset HALODB:1764329253969 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_classification_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_classification_cd_lmd_e.sql:null:3ef5e99a889f5d8a680206441341ac85fd196ef1:create

create index halodb.idx_whodd_b_atc_classification_cd_lmd_e on
    halodb.whodd_b_atc_classification_cd (
        last_modified_date,
        entity_id
    );


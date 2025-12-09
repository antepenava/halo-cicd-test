-- liquibase formatted sql
-- changeset HALODB:1764329254376 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_text_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_text_cd_id_pk.sql:null:19d3880b6fc1ac28c4168b6ba931ccb7b15cbe2f:create

create unique index halodb.idx_whodd_b_atc_text_cd_id_pk on
    halodb.whodd_b_atc_text_cd (
        whodd_b_atc_text_cd_id
    );


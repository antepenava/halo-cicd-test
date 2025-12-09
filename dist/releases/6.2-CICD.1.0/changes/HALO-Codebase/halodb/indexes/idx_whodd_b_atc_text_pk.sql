-- liquibase formatted sql
-- changeset HALODB:1764329254752 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_text_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_text_pk.sql:null:fc2a8a650ee256877945fca845ce86826c48d3e9:create

create unique index halodb.idx_whodd_b_atc_text_pk on
    halodb.whodd_b_atc_text (
        whodd_b_atc_text_id
    );


-- liquibase formatted sql
-- changeset HALODB:1764329280391 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_atc_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_atc_pk.sql:null:31d9d9a73a1d3ed0ada48cdb5441d88e8e8efc1f:create

create unique index halodb.idx_whodd_crt_jp_atc_pk on
    halodb.whodd_crt_jp_atc (
        whodd_crt_jp_atc_id
    );


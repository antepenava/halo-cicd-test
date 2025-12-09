-- liquibase formatted sql
-- changeset HALODB:1764329282873 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_version_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_version_pk.sql:null:d8d01a9f419630c0fba52a47f4274aaa0ae79eaf:create

create unique index halodb.idx_whodd_crt_jp_version_pk on
    halodb.whodd_crt_jp_version (
        whodd_crt_jp_version_id
    );


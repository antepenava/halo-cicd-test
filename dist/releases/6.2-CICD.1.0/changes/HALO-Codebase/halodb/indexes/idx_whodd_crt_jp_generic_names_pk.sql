-- liquibase formatted sql
-- changeset HALODB:1764329281108 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_generic_names_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_generic_names_pk.sql:null:8be155842e7b121c82a7baa342369a491146fa3c:create

create unique index halodb.idx_whodd_crt_jp_generic_names_pk on
    halodb.whodd_crt_jp_generic_names (
        whodd_crt_jp_generic_names_id
    );


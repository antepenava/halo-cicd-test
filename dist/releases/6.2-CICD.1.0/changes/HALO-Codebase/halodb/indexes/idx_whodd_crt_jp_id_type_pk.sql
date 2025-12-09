-- liquibase formatted sql
-- changeset HALODB:1764329282741 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_type_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_type_pk.sql:null:eb18dd7832bd890bccff893d7cc7fd96ffc4cf13:create

create unique index halodb.idx_whodd_crt_jp_id_type_pk on
    halodb.whodd_crt_jp_id_type (
        whodd_crt_jp_id_type_id
    );


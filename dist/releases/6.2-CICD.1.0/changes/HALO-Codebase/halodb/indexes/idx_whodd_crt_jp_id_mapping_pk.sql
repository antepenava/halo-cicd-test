-- liquibase formatted sql
-- changeset HALODB:1764329282114 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_pk.sql:null:1cb1a94f1648e3d9151290715512ec0c0d482d7e:create

create unique index halodb.idx_whodd_crt_jp_id_mapping_pk on
    halodb.whodd_crt_jp_id_mapping (
        whodd_crt_jp_id_mapping_id
    );


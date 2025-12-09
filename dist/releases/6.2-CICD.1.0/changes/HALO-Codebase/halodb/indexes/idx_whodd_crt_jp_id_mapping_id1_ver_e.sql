-- liquibase formatted sql
-- changeset HALODB:1764329281924 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_id1_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_id1_ver_e.sql:null:265db89291c63c619b1daf3b71bbcdc146a4649a:create

create index halodb.idx_whodd_crt_jp_id_mapping_id1_ver_e on
    halodb.whodd_crt_jp_id_mapping (
        id_1,
        whodd_crt_jp_version_id,
        entity_id
    );


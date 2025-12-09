-- liquibase formatted sql
-- changeset HALODB:1764329281789 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_id12_mt12_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_id12_mt12_ver_e.sql:null:f7b5e108bf650225824d7dd4b6ffb9c7551f0d40:create

create unique index halodb.idx_whodd_crt_jp_id_mapping_id12_mt12_ver_e on
    halodb.whodd_crt_jp_id_mapping (
        id_1,
        id_2,
        id_mapping_type_1,
        id_mapping_type_2,
        whodd_crt_jp_version_id,
        entity_id
    );


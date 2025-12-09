-- liquibase formatted sql
-- changeset HALODB:1764329267222 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_cas_num_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_cas_num_ver_e.sql:null:45712c51297e4d8a4e505876bc524d5ff325b456:create

create index halodb.idx_whodd_c_link_korea_cas_num_ver_e on
    halodb.whodd_c_link_korea_cas (
        cas_num,
        whodd_c_link_korea_version_id,
        entity_id
    );


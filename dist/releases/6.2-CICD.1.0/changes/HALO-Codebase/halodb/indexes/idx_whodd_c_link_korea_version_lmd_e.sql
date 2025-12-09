-- liquibase formatted sql
-- changeset HALODB:1764329267845 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_version_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_version_lmd_e.sql:null:93b12f568c19ac6a5256fa13cf8127d76b4f7ae4:create

create index halodb.idx_whodd_c_link_korea_version_lmd_e on
    halodb.whodd_c_link_korea_version (
        last_modified_date,
        entity_id
    );


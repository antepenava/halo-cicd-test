-- liquibase formatted sql
-- changeset HALODB:1764329282811 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_version_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_version_lmd_e.sql:null:01b90fc59782ae3ccea5b4a5939154883c1a7d40:create

create index halodb.idx_whodd_crt_jp_version_lmd_e on
    halodb.whodd_crt_jp_version (
        last_modified_date,
        entity_id
    );


-- liquibase formatted sql
-- changeset HALODB:1764329260329 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_mfr_name_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_mfr_name_ver_e.sql:null:4f40ced24bafff3daf7c3c0e15fd9680d813d28c:create

create index halodb.idx_whodd_b_mfr_name_ver_e on
    halodb.whodd_b_manufacturers (
        name,
        whodd_b_version_id,
        entity_id
    );


-- liquibase formatted sql
-- changeset HALODB:1764329275118 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_str_id_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_str_id_ver_e.sql:null:509cf8360f3e6dd9194659bf570cbfc9c9f1da34:create

create unique index halodb.idx_whodd_c_str_id_ver_e on
    halodb.whodd_c_strength (
        strength_id,
        whodd_c_version_id,
        entity_id
    );


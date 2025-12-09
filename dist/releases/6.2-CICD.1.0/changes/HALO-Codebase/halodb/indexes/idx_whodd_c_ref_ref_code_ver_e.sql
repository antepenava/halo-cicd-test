-- liquibase formatted sql
-- changeset HALODB:1764329274712 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ref_ref_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ref_ref_code_ver_e.sql:null:12edbdbb147e2cb56986a219339cabc843f047cb:create

create unique index halodb.idx_whodd_c_ref_ref_code_ver_e on
    halodb.whodd_c_reference (
        reference_code,
        whodd_c_version_id,
        entity_id
    );


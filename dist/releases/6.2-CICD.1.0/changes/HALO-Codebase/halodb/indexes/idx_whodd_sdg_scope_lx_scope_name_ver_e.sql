-- liquibase formatted sql
-- changeset HALODB:1764329286633 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_scope_lx_scope_name_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_scope_lx_scope_name_ver_e.sql:null:301af9cc0c89b47610cacb5c730999c2bea9658d:create

create index halodb.idx_whodd_sdg_scope_lx_scope_name_ver_e on
    halodb.whodd_sdg_scope_lx (
        scope_name,
        whodd_sdg_version_id,
        entity_id
    );


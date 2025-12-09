-- liquibase formatted sql
-- changeset HALODB:1764329262904 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_admin_routes_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_admin_routes_e.sql:null:89b45fd08338921592d2b76226fe9ada8139475a:create

create index halodb.idx_whodd_c_full_admin_routes_e on
    halodb.whodd_c_full (
        admin_routes,
        whodd_c_version_id,
        entity_id
    );


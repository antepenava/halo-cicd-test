-- liquibase formatted sql
-- changeset HALODB:1764329095325 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_full_admin_routes.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_full_admin_routes.sql:null:132bf6f625a6ef9bc65c29166518979f7b09af03:create

create index halodb.cidx_whodd_full_admin_routes on
    halodb.whodd_c_full (
        admin_routes
    )
        indextype is ctxsys.context;


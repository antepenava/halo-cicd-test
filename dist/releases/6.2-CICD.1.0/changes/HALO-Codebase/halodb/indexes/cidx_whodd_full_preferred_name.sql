-- liquibase formatted sql
-- changeset HALODB:1764329095960 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_full_preferred_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_full_preferred_name.sql:null:7027d7e841dc010256e1f177e4c25c99af05effe:create

create index halodb.cidx_whodd_full_preferred_name on
    halodb.whodd_c_full (
        preferred_name
    )
        indextype is ctxsys.context;


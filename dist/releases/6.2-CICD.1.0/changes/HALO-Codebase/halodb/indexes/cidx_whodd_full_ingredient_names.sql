-- liquibase formatted sql
-- changeset HALODB:1764329095647 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_full_ingredient_names.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_full_ingredient_names.sql:null:07679b210d345c804c8c872892183e08edcce2da:create

create index halodb.cidx_whodd_full_ingredient_names on
    halodb.whodd_c_full (
        ingredient_names
    )
        indextype is ctxsys.context;


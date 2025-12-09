-- liquibase formatted sql
-- changeset HALODB:1764329095713 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_full_ingredient_tokens.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_full_ingredient_tokens.sql:null:be3bfd0d7fd15c8b8bc0892f224ca1e7916f584f:create

create index halodb.cidx_whodd_full_ingredient_tokens on
    halodb.whodd_c_full (
        ingredient_tokens
    )
        indextype is ctxsys.context;


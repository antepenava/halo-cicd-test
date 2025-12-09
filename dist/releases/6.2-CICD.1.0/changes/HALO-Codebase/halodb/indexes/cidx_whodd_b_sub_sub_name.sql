-- liquibase formatted sql
-- changeset HALODB:1764329094590 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_b_sub_sub_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_b_sub_sub_name.sql:null:407378271b5ae08e095bfa13adcaaf2a7885a796:create

create index halodb.cidx_whodd_b_sub_sub_name on
    halodb.whodd_b_substances (
        substance_name
    )
        indextype is ctxsys.context;


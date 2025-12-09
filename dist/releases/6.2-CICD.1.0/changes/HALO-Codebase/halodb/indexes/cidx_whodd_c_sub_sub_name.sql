-- liquibase formatted sql
-- changeset HALODB:1764329095261 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_c_sub_sub_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_c_sub_sub_name.sql:null:ff63d844545197edbccd9a9037c79b312795d674:create

create index halodb.cidx_whodd_c_sub_sub_name on
    halodb.whodd_c_substance (
        substance_name
    )
        indextype is ctxsys.context;


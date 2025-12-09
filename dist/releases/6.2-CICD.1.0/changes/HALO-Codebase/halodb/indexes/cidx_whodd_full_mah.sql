-- liquibase formatted sql
-- changeset HALODB:1764329095780 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_whodd_full_mah.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_whodd_full_mah.sql:null:e54c811daf915549eda7da337082d9ba546b518b:create

create index halodb.cidx_whodd_full_mah on
    halodb.whodd_c_full (
        mah
    )
        indextype is ctxsys.context;


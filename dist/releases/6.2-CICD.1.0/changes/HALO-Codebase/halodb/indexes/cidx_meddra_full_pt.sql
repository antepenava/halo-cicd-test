-- liquibase formatted sql
-- changeset HALODB:1764329093825 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_meddra_full_pt.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_meddra_full_pt.sql:null:b2f9a87adeba080e48af64c15d970ed88160b09c:create

create index halodb.cidx_meddra_full_pt on
    halodb.meddra_full (
        pt_name_u
    )
        indextype is ctxsys.context;


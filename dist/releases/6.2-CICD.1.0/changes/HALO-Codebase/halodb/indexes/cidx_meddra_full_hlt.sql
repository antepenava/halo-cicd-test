-- liquibase formatted sql
-- changeset HALODB:1764329093572 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_meddra_full_hlt.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_meddra_full_hlt.sql:null:a89ad1c9e4b0cbfe413bb696e105edf9dd4b1340:create

create index halodb.cidx_meddra_full_hlt on
    halodb.meddra_full (
        hlt_name_u
    )
        indextype is ctxsys.context;


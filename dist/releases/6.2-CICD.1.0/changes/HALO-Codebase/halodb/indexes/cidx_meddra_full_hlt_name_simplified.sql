-- liquibase formatted sql
-- changeset HALODB:1764329093640 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_meddra_full_hlt_name_simplified.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_meddra_full_hlt_name_simplified.sql:null:603320444059c9d8728ff6b111b1799a7f3acd9b:create

create index halodb.cidx_meddra_full_hlt_name_simplified on
    halodb.meddra_full (
        hlt_name_simplified
    )
        indextype is ctxsys.context;


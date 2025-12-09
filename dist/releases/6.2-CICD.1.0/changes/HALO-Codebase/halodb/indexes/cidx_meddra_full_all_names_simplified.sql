-- liquibase formatted sql
-- changeset HALODB:1764329093378 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_meddra_full_all_names_simplified.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_meddra_full_all_names_simplified.sql:null:405b33bd146e3896f9637224148105b521faecaf:create

create index halodb.cidx_meddra_full_all_names_simplified on
    halodb.meddra_full (
        all_names_simplified
    )
        indextype is ctxsys.context;


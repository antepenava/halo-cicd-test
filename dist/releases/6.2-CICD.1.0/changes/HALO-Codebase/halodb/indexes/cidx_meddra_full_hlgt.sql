-- liquibase formatted sql
-- changeset HALODB:1764329093444 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_meddra_full_hlgt.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_meddra_full_hlgt.sql:null:ca14516c3e0cea00507866edd7ca65dd4a47e3e4:create

create index halodb.cidx_meddra_full_hlgt on
    halodb.meddra_full (
        hlgt_name_u
    )
        indextype is ctxsys.context;


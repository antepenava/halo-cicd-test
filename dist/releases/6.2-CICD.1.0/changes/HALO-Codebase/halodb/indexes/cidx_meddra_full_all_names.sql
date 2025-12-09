-- liquibase formatted sql
-- changeset HALODB:1764329093315 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_meddra_full_all_names.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_meddra_full_all_names.sql:null:1e814f1d3b2b20fb84d055674221cfa71ff3878a:create

create index halodb.cidx_meddra_full_all_names on
    halodb.meddra_full (
        all_names
    )
        indextype is ctxsys.context;


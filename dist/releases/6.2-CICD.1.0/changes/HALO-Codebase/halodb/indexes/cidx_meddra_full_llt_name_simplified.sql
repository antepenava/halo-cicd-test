-- liquibase formatted sql
-- changeset HALODB:1764329093764 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_meddra_full_llt_name_simplified.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_meddra_full_llt_name_simplified.sql:null:4c1ba56bee58f3cdc98b63e88d85fbc4b3c4d369:create

create index halodb.cidx_meddra_full_llt_name_simplified on
    halodb.meddra_full (
        llt_name_simplified
    )
        indextype is ctxsys.context;


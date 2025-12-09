-- liquibase formatted sql
-- changeset HALODB:1764329093700 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_meddra_full_llt.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_meddra_full_llt.sql:null:b6d2d96eb72d22e752347c12d9d6564bf0918140:create

create index halodb.cidx_meddra_full_llt on
    halodb.meddra_full (
        llt_name_u
    )
        indextype is ctxsys.context;


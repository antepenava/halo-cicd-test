-- liquibase formatted sql
-- changeset HALODB:1764329094008 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_meddra_full_soc.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_meddra_full_soc.sql:null:be353e6f083f49eca7bf37f00ef567a354f379d9:create

create index halodb.cidx_meddra_full_soc on
    halodb.meddra_full (
        soc_name_u
    )
        indextype is ctxsys.context;


-- liquibase formatted sql
-- changeset HALODB:1764329094068 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_meddra_full_soc_name_simplified.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_meddra_full_soc_name_simplified.sql:null:9c4e5ff316a17e884de663b9c83bac5a3e3e98ee:create

create index halodb.cidx_meddra_full_soc_name_simplified on
    halodb.meddra_full (
        soc_name_simplified
    )
        indextype is ctxsys.context;


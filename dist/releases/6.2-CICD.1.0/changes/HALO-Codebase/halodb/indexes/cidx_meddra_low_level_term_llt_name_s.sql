-- liquibase formatted sql
-- changeset HALODB:1764329094130 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_meddra_low_level_term_llt_name_s.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_meddra_low_level_term_llt_name_s.sql:null:7e7db1c10c097a913952de7b8b7d3123eb294e66:create

create index halodb.cidx_meddra_low_level_term_llt_name_s on
    halodb.meddra_low_level_term (
        llt_name_simplified
    )
        indextype is ctxsys.context;


-- liquibase formatted sql
-- changeset HALODB:1764329094197 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_meddra_seq_low_level_term_llt_name_s.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_meddra_seq_low_level_term_llt_name_s.sql:null:1dae9f881dea1997ec8bcd0f9dfc0b3e4f9fdbbd:create

create index halodb.cidx_meddra_seq_low_level_term_llt_name_s on
    halodb.meddra_seq_low_level_term (
        llt_name_simplified
    )
        indextype is ctxsys.context;


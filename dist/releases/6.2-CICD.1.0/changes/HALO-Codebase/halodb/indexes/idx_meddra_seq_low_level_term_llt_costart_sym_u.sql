-- liquibase formatted sql
-- changeset HALODB:1764329191725 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_llt_costart_sym_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_llt_costart_sym_u.sql:null:a0e13356731cf9229d3e2e733714c7e7595643c8:create

create index halodb.idx_meddra_seq_low_level_term_llt_costart_sym_u on
    halodb.meddra_seq_low_level_term ( upper(llt_costart_sym) );


-- liquibase formatted sql
-- changeset HALODB:1764329192083 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_low_level_term_llt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_low_level_term_llt_name_u.sql:null:0036557e18be792cc3deecf6ba201a67a9b045f0:create

create index halodb.idx_meddra_seq_low_level_term_llt_name_u on
    halodb.meddra_seq_low_level_term ( upper(llt_name) );


-- liquibase formatted sql
-- changeset HALODB:1764329183298 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_low_level_term_llt_costart_sym_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_low_level_term_llt_costart_sym_u.sql:null:b7d04888cdae7975a316244bc4cd4fedb772f445:create

create index halodb.idx_meddra_low_level_term_llt_costart_sym_u on
    halodb.meddra_low_level_term ( upper(llt_costart_sym) );


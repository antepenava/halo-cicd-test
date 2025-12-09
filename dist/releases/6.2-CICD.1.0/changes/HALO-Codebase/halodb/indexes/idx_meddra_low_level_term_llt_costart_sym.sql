-- liquibase formatted sql
-- changeset HALODB:1764329183261 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_low_level_term_llt_costart_sym.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_low_level_term_llt_costart_sym.sql:null:18de24b056b9b1752c3ae3396d4ff4f6ae605cfb:create

create index halodb.idx_meddra_low_level_term_llt_costart_sym on
    halodb.meddra_low_level_term (
        llt_costart_sym
    );


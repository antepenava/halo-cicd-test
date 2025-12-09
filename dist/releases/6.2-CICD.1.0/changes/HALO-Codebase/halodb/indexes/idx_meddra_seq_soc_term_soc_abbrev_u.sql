-- liquibase formatted sql
-- changeset HALODB:1764329194705 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_term_soc_abbrev_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_term_soc_abbrev_u.sql:null:f87e718143cbd86e355f2e3c75beaf72444c9779:create

create index halodb.idx_meddra_seq_soc_term_soc_abbrev_u on
    halodb.meddra_seq_soc_term ( upper(soc_abbrev) );


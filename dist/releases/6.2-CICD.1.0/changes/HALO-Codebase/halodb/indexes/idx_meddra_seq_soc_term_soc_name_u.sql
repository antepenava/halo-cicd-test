-- liquibase formatted sql
-- changeset HALODB:1764329194973 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_term_soc_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_term_soc_name_u.sql:null:e025ecf7d987301c7ce22b577ae68a4c6d8c2afc:create

create index halodb.idx_meddra_seq_soc_term_soc_name_u on
    halodb.meddra_seq_soc_term ( upper(soc_name) );


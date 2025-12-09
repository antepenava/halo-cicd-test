-- liquibase formatted sql
-- changeset HALODB:1764329180964 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_pref_term_hlgt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_pref_term_hlgt_name_u.sql:null:8c803b19ed4c5044de57fb4e902c5a3f7c32fab8:create

create index halodb.idx_meddra_hlgt_pref_term_hlgt_name_u on
    halodb.meddra_hlgt_pref_term ( upper(hlgt_name) );


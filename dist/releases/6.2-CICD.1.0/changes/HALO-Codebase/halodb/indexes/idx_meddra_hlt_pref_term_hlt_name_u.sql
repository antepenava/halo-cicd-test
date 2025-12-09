-- liquibase formatted sql
-- changeset HALODB:1764329182218 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_term_hlt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_term_hlt_name_u.sql:null:db926a2e5c3e58ac0e645c4cf3ae69f20f501720:create

create index halodb.idx_meddra_hlt_pref_term_hlt_name_u on
    halodb.meddra_hlt_pref_term ( upper(hlt_name) );


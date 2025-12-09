-- liquibase formatted sql
-- changeset HALODB:1764329184634 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pref_term_pt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pref_term_pt_name_u.sql:null:95e7b0dbd3ff8dcd22d31fa484d2f946e229f1cd:create

create index halodb.idx_meddra_pref_term_pt_name_u on
    halodb.meddra_pref_term ( upper(pt_name) );


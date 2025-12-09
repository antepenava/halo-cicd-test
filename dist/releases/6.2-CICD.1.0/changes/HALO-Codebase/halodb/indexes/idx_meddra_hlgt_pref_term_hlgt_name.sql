-- liquibase formatted sql
-- changeset HALODB:1764329180909 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlgt_pref_term_hlgt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlgt_pref_term_hlgt_name.sql:null:1b41bd6cefa5fbd4f34002a385434d9f529bda14:create

create index halodb.idx_meddra_hlgt_pref_term_hlgt_name on
    halodb.meddra_hlgt_pref_term (
        hlgt_name
    );


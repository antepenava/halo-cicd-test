-- liquibase formatted sql
-- changeset HALODB:1764329187647 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_hlgt_hlt_comp_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_hlgt_hlt_comp_language_code_u.sql:null:71b5c3d2c0b34e572cdd4d5f808fa986b8bf6fc6:create

create index halodb.idx_meddra_seq_hlgt_hlt_comp_language_code_u on
    halodb.meddra_seq_hlgt_hlt_comp ( upper(language_code) );


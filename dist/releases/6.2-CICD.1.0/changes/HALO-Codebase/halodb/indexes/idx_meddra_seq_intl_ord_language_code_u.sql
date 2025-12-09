-- liquibase formatted sql
-- changeset HALODB:1764329190735 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_intl_ord_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_intl_ord_language_code_u.sql:null:3b9b37f6c04292a08ac46c78eeb7ab09977325db:create

create index halodb.idx_meddra_seq_intl_ord_language_code_u on
    halodb.meddra_seq_intl_ord ( upper(language_code) );


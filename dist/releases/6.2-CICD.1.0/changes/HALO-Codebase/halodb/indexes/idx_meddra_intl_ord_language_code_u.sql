-- liquibase formatted sql
-- changeset HALODB:1764329182857 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_intl_ord_language_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_intl_ord_language_code_u.sql:null:a6948187c36fdca25a69a277bd2aedded9f9b295:create

create index halodb.idx_meddra_intl_ord_language_code_u on
    halodb.meddra_intl_ord ( upper(language_code) );


-- liquibase formatted sql
-- changeset HALODB:1764329182992 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_intl_ord_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_intl_ord_mv_lang.sql:null:cce926d7f7b5e3c8a081007eed0c5e72e4cf4394:create

create index halodb.idx_meddra_intl_ord_mv_lang on
    halodb.meddra_intl_ord (
        meddra_version,
        language_code
    );


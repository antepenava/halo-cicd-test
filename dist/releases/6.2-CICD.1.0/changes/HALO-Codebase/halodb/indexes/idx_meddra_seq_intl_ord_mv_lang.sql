-- liquibase formatted sql
-- changeset HALODB:1764329190953 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_intl_ord_mv_lang.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_intl_ord_mv_lang.sql:null:e80069c2859d30d8b44f655292aa35994624b853:create

create index halodb.idx_meddra_seq_intl_ord_mv_lang on
    halodb.meddra_seq_intl_ord (
        meddra_version,
        language_code
    );


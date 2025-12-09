-- liquibase formatted sql
-- changeset HALODB:1764329190663 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_intl_ord_language_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_intl_ord_language_code.sql:null:b0db22e34c564cf52b97652b97205660c69d7859:create

create index halodb.idx_meddra_seq_intl_ord_language_code on
    halodb.meddra_seq_intl_ord (
        language_code
    );


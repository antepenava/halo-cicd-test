-- liquibase formatted sql
-- changeset HALODB:1764329190531 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_intl_ord_intl_ord_action_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_intl_ord_intl_ord_action_code.sql:null:401e674490792dd47244119cc72487ee95ee6353:create

create index halodb.idx_meddra_seq_intl_ord_intl_ord_action_code on
    halodb.meddra_seq_intl_ord (
        intl_ord_action_code
    );


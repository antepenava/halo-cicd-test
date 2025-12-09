-- liquibase formatted sql
-- changeset HALODB:1764329103753 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_data_slice_seq_no.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_data_slice_seq_no.sql:null:c2023adb34f7a9a03d92fafc70ca3f9b5f8e6f0c:create

create index halodb.idx_data_slice_seq_no on
    halodb.mart_dataquery_dec_ll (
        data_slice_seq_no,
        run_master_id,
        run_revision
    );


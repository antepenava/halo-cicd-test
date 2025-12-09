-- liquibase formatted sql
-- changeset HALODB:1764329212137 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_ref_multi_dev_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_ref_multi_dev_delete_log_deleted_timestamp.sql:null:fcb5bbfa460763e1de29c6f8090e08501e77301e:create

create index halodb.idx_mir_mfr_ref_multi_dev_delete_log_deleted_timestamp on
    halodb.mir_mfr_ref_multi_dev_delete_log (
        deleted_timestamp
    );


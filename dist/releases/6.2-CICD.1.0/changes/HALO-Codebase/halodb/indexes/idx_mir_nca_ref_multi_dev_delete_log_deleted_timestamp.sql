-- liquibase formatted sql
-- changeset HALODB:1764329212904 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_nca_ref_multi_dev_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_nca_ref_multi_dev_delete_log_deleted_timestamp.sql:null:c564c5069c06d858aa50259e99af5b10721f0057:create

create index halodb.idx_mir_nca_ref_multi_dev_delete_log_deleted_timestamp on
    halodb.mir_nca_ref_multi_dev_delete_log (
        deleted_timestamp
    );


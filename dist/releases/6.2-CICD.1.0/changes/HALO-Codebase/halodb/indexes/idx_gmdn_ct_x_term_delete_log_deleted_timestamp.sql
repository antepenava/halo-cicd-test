-- liquibase formatted sql
-- changeset HALODB:1764329105783 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_x_term_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_x_term_delete_log_deleted_timestamp.sql:null:228696bb96b172569ee320a95a0614890047da2a:create

create index halodb.idx_gmdn_ct_x_term_delete_log_deleted_timestamp on
    halodb.gmdn_ct_x_term_delete_log (
        deleted_timestamp
    );


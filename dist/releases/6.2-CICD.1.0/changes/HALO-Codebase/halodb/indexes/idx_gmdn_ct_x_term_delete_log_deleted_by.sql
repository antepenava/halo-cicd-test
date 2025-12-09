-- liquibase formatted sql
-- changeset HALODB:1764329105679 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_x_term_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_x_term_delete_log_deleted_by.sql:null:c5bb4a28ba2a6db10062dfe8b80c1aba40ae2f53:create

create index halodb.idx_gmdn_ct_x_term_delete_log_deleted_by on
    halodb.gmdn_ct_x_term_delete_log (
        deleted_by
    );


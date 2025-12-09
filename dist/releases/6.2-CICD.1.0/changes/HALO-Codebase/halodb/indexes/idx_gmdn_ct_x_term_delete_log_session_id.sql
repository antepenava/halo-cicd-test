-- liquibase formatted sql
-- changeset HALODB:1764329105887 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_x_term_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_x_term_delete_log_session_id.sql:null:0e4e0c6829b218851af4e13efdec9f0761b0e523:create

create index halodb.idx_gmdn_ct_x_term_delete_log_session_id on
    halodb.gmdn_ct_x_term_delete_log (
        session_id
    );


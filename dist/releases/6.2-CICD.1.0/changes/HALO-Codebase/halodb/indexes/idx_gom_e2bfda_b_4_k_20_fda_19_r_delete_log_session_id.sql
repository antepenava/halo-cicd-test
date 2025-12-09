-- liquibase formatted sql
-- changeset HALODB:1764329115578 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_session_id.sql:null:69039a61b5a5059c32d59109dbb22bebfdb6bcaa:create

create index halodb.idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_session_id on
    halodb.gom_e2bfda_b_4_k_20_fda_19_r_delete_log (
        session_id
    );


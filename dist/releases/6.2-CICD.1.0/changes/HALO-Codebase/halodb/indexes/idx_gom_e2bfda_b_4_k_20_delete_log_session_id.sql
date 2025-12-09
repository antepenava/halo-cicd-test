-- liquibase formatted sql
-- changeset HALODB:1764329115181 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2bfda_b_4_k_20_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2bfda_b_4_k_20_delete_log_session_id.sql:null:dffbbf89e44ea80d5ef167cc30982ccbb04a19cf:create

create index halodb.idx_gom_e2bfda_b_4_k_20_delete_log_session_id on
    halodb.gom_e2bfda_b_4_k_20_delete_log (
        session_id
    );


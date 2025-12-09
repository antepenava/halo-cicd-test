-- liquibase formatted sql
-- changeset HALODB:1764329121737 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_9_2_r_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_9_2_r_delete_log_session_id.sql:null:c8935811f721aee4b7470d925ec33f9d67b10749:create

create index halodb.idx_gom_e2br3_d_9_2_r_delete_log_session_id on
    halodb.gom_e2br3_d_9_2_r_delete_log (
        session_id
    );


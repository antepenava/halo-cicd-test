-- liquibase formatted sql
-- changeset HALODB:1764329206172 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_ukab_cert_num_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_ukab_cert_num_delete_log_session_id.sql:null:ced79fc74fcb13c6990488a73435d260102c9eb2:create

create index halodb.idx_mir_dev_ukab_cert_num_delete_log_session_id on
    halodb.mir_dev_ukab_cert_num_delete_log (
        session_id
    );


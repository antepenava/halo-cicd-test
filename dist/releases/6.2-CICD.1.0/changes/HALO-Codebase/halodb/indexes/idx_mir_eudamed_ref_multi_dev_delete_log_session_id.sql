-- liquibase formatted sql
-- changeset HALODB:1764329209703 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_eudamed_ref_multi_dev_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_eudamed_ref_multi_dev_delete_log_session_id.sql:null:bd10ae23d4937825dc2f27eb449c4854965b9e07:create

create index halodb.idx_mir_eudamed_ref_multi_dev_delete_log_session_id on
    halodb.mir_eudamed_ref_multi_dev_delete_log (
        session_id
    );


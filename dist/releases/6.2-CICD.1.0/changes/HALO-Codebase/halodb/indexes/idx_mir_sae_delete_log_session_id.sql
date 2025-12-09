-- liquibase formatted sql
-- changeset HALODB:1764329215841 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_sae_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_sae_delete_log_session_id.sql:null:b8bbcdbf6212c7c383c59723df058436757bb438:create

create index halodb.idx_mir_sae_delete_log_session_id on
    halodb.mir_sae_delete_log (
        session_id
    );


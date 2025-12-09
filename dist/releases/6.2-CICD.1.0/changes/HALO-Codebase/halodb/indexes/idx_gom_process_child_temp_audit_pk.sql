-- liquibase formatted sql
-- changeset HALODB:1764329136038 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_child_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_child_temp_audit_pk.sql:null:58039f42e9b0c36bf8cd1226cc99ae5abd404679:create

create unique index halodb.idx_gom_process_child_temp_audit_pk on
    halodb.gom_process_child_temp_audit (
        audit_seq,
        old_new
    );


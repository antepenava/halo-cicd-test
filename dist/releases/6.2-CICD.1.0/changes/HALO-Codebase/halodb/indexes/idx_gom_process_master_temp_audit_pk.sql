-- liquibase formatted sql
-- changeset HALODB:1764329137207 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_temp_audit_pk.sql:null:bd267a5a36d432e90c6773b42c2e6fc0f34c3be3:create

create unique index halodb.idx_gom_process_master_temp_audit_pk on
    halodb.gom_process_master_temp_audit (
        audit_seq,
        old_new
    );


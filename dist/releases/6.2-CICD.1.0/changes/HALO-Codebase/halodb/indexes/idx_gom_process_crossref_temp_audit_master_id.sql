-- liquibase formatted sql
-- changeset HALODB:1764329136201 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_crossref_temp_audit_master_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_crossref_temp_audit_master_id.sql:null:973c44cf4357e4c05f295dbb340d8cba2eef5385:create

create index halodb.idx_gom_process_crossref_temp_audit_master_id on
    halodb.gom_process_crossref_temp_audit (
        master_id
    );


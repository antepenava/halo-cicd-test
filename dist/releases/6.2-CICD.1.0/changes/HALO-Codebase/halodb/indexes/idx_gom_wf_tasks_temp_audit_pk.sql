-- liquibase formatted sql
-- changeset HALODB:1764329148991 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_tasks_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_tasks_temp_audit_pk.sql:null:2e0e85cf0a374dd938968faed1992484018eac06:create

create unique index halodb.idx_gom_wf_tasks_temp_audit_pk on
    halodb.gom_wf_tasks_temp_audit (
        audit_seq,
        old_new
    );


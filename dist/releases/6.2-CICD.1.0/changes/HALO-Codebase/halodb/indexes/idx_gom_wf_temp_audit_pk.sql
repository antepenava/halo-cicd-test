-- liquibase formatted sql
-- changeset HALODB:1764329149099 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_temp_audit_pk.sql:null:fb449a7e0e9be70b2661b436565a274944a164a3:create

create unique index halodb.idx_gom_wf_temp_audit_pk on
    halodb.gom_wf_temp_audit (
        audit_seq,
        old_new
    );


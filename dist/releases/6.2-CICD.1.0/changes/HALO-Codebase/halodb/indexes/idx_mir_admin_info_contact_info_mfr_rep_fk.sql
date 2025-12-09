-- liquibase formatted sql
-- changeset HALODB:1764329202762 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_admin_info_contact_info_mfr_rep_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_admin_info_contact_info_mfr_rep_fk.sql:null:a6b0d0dd1a8fa0663cadbaf2f36c7ad05890a97f:create

create index halodb.idx_mir_admin_info_contact_info_mfr_rep_fk on
    halodb.mir_admin_info (
        mir_contact_info_rep_mfr_id
    );


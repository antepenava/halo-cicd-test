-- liquibase formatted sql
-- changeset HALODB:1764329202697 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_admin_info_contact_info_auth_rep_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_admin_info_contact_info_auth_rep_fk.sql:null:8e7b1f53cfdee8de43e9d6cd974787cffc083d26:create

create index halodb.idx_mir_admin_info_contact_info_auth_rep_fk on
    halodb.mir_admin_info (
        mir_contact_info_rep_ar_id
    );


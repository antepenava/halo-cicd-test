-- liquibase formatted sql
-- changeset HALODB:1764329202823 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_admin_info_contact_info_other_rep_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_admin_info_contact_info_other_rep_fk.sql:null:e733a6b4a238a3062518a32a7238012ec4b070b4:create

create index halodb.idx_mir_admin_info_contact_info_other_rep_fk on
    halodb.mir_admin_info (
        mir_contact_info_rep_other_id
    );


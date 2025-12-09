-- liquibase formatted sql
-- changeset HALODB:1764329202571 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mfr_ref_fsca_admin_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mfr_ref_fsca_admin_info_fk.sql:null:ad8d18c54ea2d9caf072bcb10bbd55925c0d5e9b:create

create index halodb.idx_mfr_ref_fsca_admin_info_fk on
    halodb.mir_mfr_ref_fsca (
        mir_admin_info_id
    );


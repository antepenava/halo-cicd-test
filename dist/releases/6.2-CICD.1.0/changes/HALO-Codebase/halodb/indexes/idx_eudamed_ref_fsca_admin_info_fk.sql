-- liquibase formatted sql
-- changeset HALODB:1764329104153 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_eudamed_ref_fsca_admin_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_eudamed_ref_fsca_admin_info_fk.sql:null:391e427019223b47b5841e7db1e8f35993f15658:create

create index halodb.idx_eudamed_ref_fsca_admin_info_fk on
    halodb.mir_eudamed_ref_fsca (
        mir_admin_info_id
    );


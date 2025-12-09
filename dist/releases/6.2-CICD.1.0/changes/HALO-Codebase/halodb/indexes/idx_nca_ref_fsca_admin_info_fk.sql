-- liquibase formatted sql
-- changeset HALODB:1764329248537 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_nca_ref_fsca_admin_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_nca_ref_fsca_admin_info_fk.sql:null:2c57099ec0755a3d576614edc680edf90a747e98:create

create index halodb.idx_nca_ref_fsca_admin_info_fk on
    halodb.mir_nca_ref_fsca (
        mir_admin_info_id
    );


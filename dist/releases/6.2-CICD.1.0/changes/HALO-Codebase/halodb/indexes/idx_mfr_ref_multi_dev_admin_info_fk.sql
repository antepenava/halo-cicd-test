-- liquibase formatted sql
-- changeset HALODB:1764329202634 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mfr_ref_multi_dev_admin_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mfr_ref_multi_dev_admin_info_fk.sql:null:c7da0455c9a68778fd16e68ddef77c3b6f4bbc8f:create

create index halodb.idx_mfr_ref_multi_dev_admin_info_fk on
    halodb.mir_mfr_ref_multi_dev (
        mir_admin_info_id
    );


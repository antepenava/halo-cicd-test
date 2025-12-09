-- liquibase formatted sql
-- changeset HALODB:1764329104229 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_eudamed_ref_multidev_admin_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_eudamed_ref_multidev_admin_info_fk.sql:null:0ef99471f817614492819a2c7f24b04947c0be1c:create

create index halodb.idx_eudamed_ref_multidev_admin_info_fk on
    halodb.mir_eudamed_ref_multi_dev (
        mir_admin_info_id
    );


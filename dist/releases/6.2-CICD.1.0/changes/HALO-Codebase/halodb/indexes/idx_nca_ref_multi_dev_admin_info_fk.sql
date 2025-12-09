-- liquibase formatted sql
-- changeset HALODB:1764329248603 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_nca_ref_multi_dev_admin_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_nca_ref_multi_dev_admin_info_fk.sql:null:5e0156ee02b3f15475b5fb7dd40bbc38b70185af:create

create index halodb.idx_nca_ref_multi_dev_admin_info_fk on
    halodb.mir_nca_ref_multi_dev (
        mir_admin_info_id
    );


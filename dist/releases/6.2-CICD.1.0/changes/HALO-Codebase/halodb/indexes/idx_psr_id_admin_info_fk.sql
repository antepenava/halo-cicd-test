-- liquibase formatted sql
-- changeset HALODB:1764329250206 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_psr_id_admin_info_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_psr_id_admin_info_fk.sql:null:32929a9f32db6c49fb53ebbd892e4e5e90b55160:create

create index halodb.idx_psr_id_admin_info_fk on
    halodb.mir_psr_id (
        mir_admin_info_id
    );


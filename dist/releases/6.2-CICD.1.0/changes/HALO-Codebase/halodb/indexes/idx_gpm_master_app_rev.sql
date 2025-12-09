-- liquibase formatted sql
-- changeset HALODB:1764329150363 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_master_app_rev.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_master_app_rev.sql:null:7b629ce2f6d6e90ac2a7b39a4623702f2689ec9b:create

create index halodb.idx_gpm_master_app_rev on
    halodb.gom_process_master (
        master_approved_revision
    );


-- liquibase formatted sql
-- changeset HALODB:1764329150917 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_parent_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_parent_id.sql:null:04bb926719fea05802916822dfe244f8488da8e4:create

create index halodb.idx_gpm_parent_id on
    halodb.gom_process_master (
        master_parent_id
    );


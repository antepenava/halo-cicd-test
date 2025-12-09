-- liquibase formatted sql
-- changeset HALODB:1764329150586 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_master_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_master_id.sql:null:00910747d3d3d25051896c11a04cbba1e2fe1b96:create

create index halodb.idx_gpm_master_id on
    halodb.gom_process_master (
        master_id
    );


-- liquibase formatted sql
-- changeset HALODB:1764329151076 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_source_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_source_id.sql:null:62e51bad6b699ae854e3db951b25a06442755b48:create

create index halodb.idx_gpm_source_id on
    halodb.gom_process_master (
        source_system_ref
    );


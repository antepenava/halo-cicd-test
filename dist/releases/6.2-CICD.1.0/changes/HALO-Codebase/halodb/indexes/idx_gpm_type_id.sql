-- liquibase formatted sql
-- changeset HALODB:1764329151214 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_type_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_type_id.sql:null:a0e9d55d416b6e1942f4c8df9b7017d8bb5c139c:create

create index halodb.idx_gpm_type_id on
    halodb.gom_process_master (
        master_type
    );


-- liquibase formatted sql
-- changeset HALODB:1764329149818 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_current_rev.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_current_rev.sql:null:4611920d66113818942c141676681db643c3d1b2:create

create index halodb.idx_gpm_current_rev on
    halodb.gom_process_master (
        current_revision
    );


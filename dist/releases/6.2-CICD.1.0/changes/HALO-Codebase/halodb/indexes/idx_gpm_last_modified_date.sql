-- liquibase formatted sql
-- changeset HALODB:1764329150081 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_last_modified_date.sql:null:67a34fff6a62f95775e598d1e998d447e8c7182e:create

create index halodb.idx_gpm_last_modified_date on
    halodb.gom_process_master (
        last_modified_date
    );


-- liquibase formatted sql
-- changeset HALODB:1764329098188 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_master_x_keyw_idx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_master_x_keyw_idx1.sql:null:bf0df8d13f8ac1e824138eff6411dab896e2e72c:create

create index halodb.gom_process_master_x_keyw_idx1 on
    halodb.gom_process_master_x_keywords (
        master_id
    );


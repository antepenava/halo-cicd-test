-- liquibase formatted sql
-- changeset HALODB:1764329150247 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_linked_records_mr.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_linked_records_mr.sql:null:c12f2326af839e866f0c579a42f482604c3d892b:create

create index halodb.idx_gpm_linked_records_mr on
    halodb.gom_process_master_linked_records (
        master_id,
        revision
    );


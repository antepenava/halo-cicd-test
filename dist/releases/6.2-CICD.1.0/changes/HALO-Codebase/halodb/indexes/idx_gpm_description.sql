-- liquibase formatted sql
-- changeset HALODB:1764329149868 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_description.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_description.sql:null:5bd9853808bafac24ec929bb6019c5f7d0beeeb3:create

create index halodb.idx_gpm_description on
    halodb.gom_process_master ( substr(master_description, 1, 1500) );


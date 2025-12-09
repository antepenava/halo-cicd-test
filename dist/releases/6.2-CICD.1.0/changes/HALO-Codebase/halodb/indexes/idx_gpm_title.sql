-- liquibase formatted sql
-- changeset HALODB:1764329151119 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_title.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_title.sql:null:850855e26d4a17cc4412187ad1f2291f8a460da2:create

create index halodb.idx_gpm_title on
    halodb.gom_process_master ( substr(master_title, 1, 1500) );


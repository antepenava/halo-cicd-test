-- liquibase formatted sql
-- changeset HALODB:1764329151162 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_title_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_title_u.sql:null:c8a2113da09241db09f102d54b961eaf599204e3:create

create index halodb.idx_gpm_title_u on
    halodb.gom_process_master ( substr(
        upper(master_title),
        1,
        1500
    ) );


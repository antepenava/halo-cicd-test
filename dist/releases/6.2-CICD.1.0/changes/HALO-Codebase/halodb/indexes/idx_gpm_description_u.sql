-- liquibase formatted sql
-- changeset HALODB:1764329149923 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_description_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_description_u.sql:null:f62dc8a37fa6501963c336560d7a76da47174286:create

create index halodb.idx_gpm_description_u on
    halodb.gom_process_master ( upper(substr(master_description, 1, 1500)) );


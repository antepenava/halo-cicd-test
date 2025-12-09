-- liquibase formatted sql
-- changeset HALODB:1764329237476 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_last_modified_date.sql:null:117c3cd7b1f7566b2ed6842e40b5855424e30c06:create

create index halodb.idx_mpd_sp_last_modified_date on
    halodb.mpd_sp (
        last_modified_date
    );


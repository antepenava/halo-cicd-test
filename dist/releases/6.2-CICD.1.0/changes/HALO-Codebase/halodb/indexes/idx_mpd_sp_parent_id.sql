-- liquibase formatted sql
-- changeset HALODB:1764329238856 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_parent_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_parent_id.sql:null:484d93c864b3b8e74a232aaa432bc2cd9a260fe7:create

create index halodb.idx_mpd_sp_parent_id on
    halodb.mpd_sp (
        mpd_sp_parent_id
    );


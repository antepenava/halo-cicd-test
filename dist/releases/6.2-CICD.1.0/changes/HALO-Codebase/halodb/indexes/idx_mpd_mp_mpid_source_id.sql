-- liquibase formatted sql
-- changeset HALODB:1764329225215 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_mpid_source_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_mpid_source_id.sql:null:5cd5cc03d68d2e60b205562747e7cfd5b6344a65:create

create index halodb.idx_mpd_mp_mpid_source_id on
    halodb.mpd_mp_mpid (
        mpd_st_source_id
    );


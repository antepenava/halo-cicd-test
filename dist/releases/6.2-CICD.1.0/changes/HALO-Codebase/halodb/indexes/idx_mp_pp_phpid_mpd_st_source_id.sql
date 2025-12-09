-- liquibase formatted sql
-- changeset HALODB:1764329217898 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mp_pp_phpid_mpd_st_source_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mp_pp_phpid_mpd_st_source_id.sql:null:dba0e2d3ee46f7f8d083ca448b250191a234f2e1:create

create index halodb.idx_mp_pp_phpid_mpd_st_source_id on
    halodb.mpd_mp_pp_phpid (
        mpd_st_source_id
    );


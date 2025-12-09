-- liquibase formatted sql
-- changeset HALODB:1764329247668 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_subid_mpd_st_source_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_subid_mpd_st_source_id.sql:null:6d2eed2ca2389573629d78a1a4bed8e8d5d545fc:create

create index halodb.idx_mpd_substance_subid_mpd_st_source_id on
    halodb.mpd_substance_subid (
        mpd_st_source_id
    );


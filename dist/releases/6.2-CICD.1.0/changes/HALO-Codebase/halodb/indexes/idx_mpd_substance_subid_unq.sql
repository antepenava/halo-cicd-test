-- liquibase formatted sql
-- changeset HALODB:1764329248001 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_subid_unq.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_subid_unq.sql:null:8bd56f4a0fd58e5d96b3e7e492a6ee230d680e9d:create

create unique index halodb.idx_mpd_substance_subid_unq on
    halodb.mpd_substance_subid (
        mpd_substance_id,
        public_subid,
        mpd_st_source_id
    );


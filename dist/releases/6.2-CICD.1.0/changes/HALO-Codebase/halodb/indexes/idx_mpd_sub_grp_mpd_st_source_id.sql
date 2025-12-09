-- liquibase formatted sql
-- changeset HALODB:1764329243432 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sub_grp_mpd_st_source_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sub_grp_mpd_st_source_id.sql:null:09c1ab7813eaf4fac7420f1acbc0c537390208d6:create

create index halodb.idx_mpd_sub_grp_mpd_st_source_id on
    halodb.mpd_substance_group (
        mpd_st_source_id
    );


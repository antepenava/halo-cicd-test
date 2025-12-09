-- liquibase formatted sql
-- changeset HALODB:1764329237980 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_mp_pp_mpd_mp_pp_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_mp_pp_mpd_mp_pp_fk.sql:null:52a462c1cdef6866d83d95bdef6043e6711a7848:create

create index halodb.idx_mpd_sp_link_mp_pp_mpd_mp_pp_fk on
    halodb.mpd_sp_link_mp_pp (
        mpd_mp_pp_id
    );


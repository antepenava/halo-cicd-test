-- liquibase formatted sql
-- changeset HALODB:1764329228908 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_tmp_subs_sp_seq.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_tmp_subs_sp_seq.sql:null:e88352be77efdf0fd1907f00a6f49c07fb562032:create

create index halodb.idx_mpd_mp_pp_tmp_subs_sp_seq on
    halodb.mpd_mp_pp (
        mpd_sp_subs_sp_seq
    );


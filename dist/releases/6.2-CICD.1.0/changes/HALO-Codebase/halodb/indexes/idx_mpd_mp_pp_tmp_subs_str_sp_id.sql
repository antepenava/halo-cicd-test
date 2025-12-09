-- liquibase formatted sql
-- changeset HALODB:1764329229069 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_tmp_subs_str_sp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_tmp_subs_str_sp_id.sql:null:ba0841225b8a371eb0d759946504e56988cf7b47:create

create index halodb.idx_mpd_mp_pp_tmp_subs_str_sp_id on
    halodb.mpd_mp_pp (
        mpd_sp_subs_str_sp_id
    );


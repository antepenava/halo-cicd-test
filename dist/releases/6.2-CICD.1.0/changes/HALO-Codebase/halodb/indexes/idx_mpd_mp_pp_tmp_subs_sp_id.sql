-- liquibase formatted sql
-- changeset HALODB:1764329228853 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_tmp_subs_sp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_tmp_subs_sp_id.sql:null:1302c4ccb89bcbd36338ca9525c0e48c4fb0c01e:create

create index halodb.idx_mpd_mp_pp_tmp_subs_sp_id on
    halodb.mpd_mp_pp (
        mpd_sp_subs_sp_id
    );


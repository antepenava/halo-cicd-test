-- liquibase formatted sql
-- changeset HALODB:1764329229117 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_tmp_subs_str_sp_seq.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_tmp_subs_str_sp_seq.sql:null:7792400ea9a5450fd5b64f609da17c8d5a824c32:create

create index halodb.idx_mpd_mp_pp_tmp_subs_str_sp_seq on
    halodb.mpd_mp_pp (
        mpd_sp_subs_str_sp_seq
    );


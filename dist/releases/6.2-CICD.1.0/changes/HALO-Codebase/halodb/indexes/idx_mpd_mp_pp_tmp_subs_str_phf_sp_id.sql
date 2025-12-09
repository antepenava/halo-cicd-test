-- liquibase formatted sql
-- changeset HALODB:1764329228963 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_tmp_subs_str_phf_sp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_tmp_subs_str_phf_sp_id.sql:null:c65b1694f5a41c9648c166c71d93bde216b16af0:create

create index halodb.idx_mpd_mp_pp_tmp_subs_str_phf_sp_id on
    halodb.mpd_mp_pp (
        mpd_sp_subs_str_phf_sp_id
    );


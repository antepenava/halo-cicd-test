-- liquibase formatted sql
-- changeset HALODB:1764329228582 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_tmp_halo_code_subs_str_phf.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_tmp_halo_code_subs_str_phf.sql:null:3fc04d62739bdff5a106ce3fdbd87481c3811f55:create

create index halodb.idx_mpd_mp_pp_tmp_halo_code_subs_str_phf on
    halodb.mpd_mp_pp (
        halo_code_subs_str_phf
    );


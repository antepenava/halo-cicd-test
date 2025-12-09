-- liquibase formatted sql
-- changeset HALODB:1764329228476 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_tmp_halo_code_subs_phf.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_tmp_halo_code_subs_phf.sql:null:c825556fe5e5ce0369f559bf95c67cc525467198:create

create index halodb.idx_mpd_mp_pp_tmp_halo_code_subs_phf on
    halodb.mpd_mp_pp (
        halo_code_subs_phf
    );


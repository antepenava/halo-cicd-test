-- liquibase formatted sql
-- changeset HALODB:1764329228759 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_tmp_subs_phf_sp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_tmp_subs_phf_sp_id.sql:null:8028b717ce95df0cd87b8e13c9ba9fc976bf0530:create

create index halodb.idx_mpd_mp_pp_tmp_subs_phf_sp_id on
    halodb.mpd_mp_pp (
        mpd_sp_subs_phf_sp_id
    );


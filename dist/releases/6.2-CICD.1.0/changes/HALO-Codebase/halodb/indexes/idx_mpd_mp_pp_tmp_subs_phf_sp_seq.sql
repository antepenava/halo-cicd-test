-- liquibase formatted sql
-- changeset HALODB:1764329228803 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_tmp_subs_phf_sp_seq.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_tmp_subs_phf_sp_seq.sql:null:ec512d57d7d9becc749d76c12f58eabe5b5a097e:create

create index halodb.idx_mpd_mp_pp_tmp_subs_phf_sp_seq on
    halodb.mpd_mp_pp (
        mpd_sp_subs_phf_sp_seq
    );


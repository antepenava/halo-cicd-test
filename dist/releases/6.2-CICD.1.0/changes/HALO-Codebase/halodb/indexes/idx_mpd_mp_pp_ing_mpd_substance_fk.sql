-- liquibase formatted sql
-- changeset HALODB:1764329227283 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_ing_mpd_substance_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_ing_mpd_substance_fk.sql:null:cfc9a78dc4371a1f0d0513c0ba9d1600a950e033:create

create index halodb.idx_mpd_mp_pp_ing_mpd_substance_fk on
    halodb.mpd_mp_pp_ing (
        mpd_substance_id
    );


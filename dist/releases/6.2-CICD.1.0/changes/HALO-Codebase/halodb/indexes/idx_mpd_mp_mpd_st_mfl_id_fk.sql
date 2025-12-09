-- liquibase formatted sql
-- changeset HALODB:1764329224557 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_mpd_st_mfl_id_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_mpd_st_mfl_id_fk.sql:null:814c770dae198b9f76e3dbab1ecb11e06935eba5:create

create index halodb.idx_mpd_mp_mpd_st_mfl_id_fk on
    halodb.mpd_mp (
        mpd_st_mfl_id
    );


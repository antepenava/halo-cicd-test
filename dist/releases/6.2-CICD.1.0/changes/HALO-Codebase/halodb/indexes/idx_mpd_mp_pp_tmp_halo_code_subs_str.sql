-- liquibase formatted sql
-- changeset HALODB:1764329228529 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_tmp_halo_code_subs_str.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_tmp_halo_code_subs_str.sql:null:01ba2caa414e7d8702d374ab893a73e97c148e97:create

create index halodb.idx_mpd_mp_pp_tmp_halo_code_subs_str on
    halodb.mpd_mp_pp (
        halo_code_subs_str
    );


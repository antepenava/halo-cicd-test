-- liquibase formatted sql
-- changeset HALODB:1764329228420 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_tmp_halo_code_subs.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_tmp_halo_code_subs.sql:null:ed3c62a01946c3c86e8ff66d810102c99e1b3ad5:create

create index halodb.idx_mpd_mp_pp_tmp_halo_code_subs on
    halodb.mpd_mp_pp (
        halo_code_subs
    );


-- liquibase formatted sql
-- changeset HALODB:1764329218084 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mp_pp_roa_mpd_mp_pp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mp_pp_roa_mpd_mp_pp_id.sql:null:2db9333aff8fe7b21cbc1492ffadb61908f4d36b:create

create index halodb.idx_mp_pp_roa_mpd_mp_pp_id on
    halodb.mpd_mp_pp_roa (
        mpd_mp_pp_id
    );


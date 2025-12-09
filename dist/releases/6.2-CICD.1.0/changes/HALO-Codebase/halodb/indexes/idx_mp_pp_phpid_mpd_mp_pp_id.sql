-- liquibase formatted sql
-- changeset HALODB:1764329217835 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mp_pp_phpid_mpd_mp_pp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mp_pp_phpid_mpd_mp_pp_id.sql:null:fa913872d5aab23989a7992bd47a18b906697aa0:create

create index halodb.idx_mp_pp_phpid_mpd_mp_pp_id on
    halodb.mpd_mp_pp_phpid (
        mpd_mp_pp_id
    );


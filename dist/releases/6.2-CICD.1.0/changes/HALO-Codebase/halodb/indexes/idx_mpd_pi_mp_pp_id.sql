-- liquibase formatted sql
-- changeset HALODB:1764329233896 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_mp_pp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_mp_pp_id.sql:null:10db318aacb6c894624d5db2da8fa1d54aaf2af1:create

create index halodb.idx_mpd_pi_mp_pp_id on
    halodb.mpd_pi (
        mpd_mp_pp_id
    );


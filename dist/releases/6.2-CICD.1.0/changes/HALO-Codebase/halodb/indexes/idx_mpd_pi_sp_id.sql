-- liquibase formatted sql
-- changeset HALODB:1764329234692 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_sp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_sp_id.sql:null:27831717826f0030ebd4d2263e5cbbfedd04a9a0:create

create index halodb.idx_mpd_pi_sp_id on
    halodb.mpd_pi (
        mpd_sp_id
    );


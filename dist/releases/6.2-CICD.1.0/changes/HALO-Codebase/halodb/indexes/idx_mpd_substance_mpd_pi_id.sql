-- liquibase formatted sql
-- changeset HALODB:1764329245197 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_mpd_pi_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_mpd_pi_id.sql:null:3395bdd328456e62bd04803ee6a39b9b6e02b897:create

create index halodb.idx_mpd_substance_mpd_pi_id on
    halodb.mpd_substance (
        mpd_pi_id
    );


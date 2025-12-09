-- liquibase formatted sql
-- changeset HALODB:1764329238583 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_pi_mpd_pi_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_pi_mpd_pi_id.sql:null:8f39fc13b34779844890ce37f8bbeaa96df511bc:create

create index halodb.idx_mpd_sp_link_pi_mpd_pi_id on
    halodb.mpd_sp_link_pi (
        mpd_pi_id
    );


-- liquibase formatted sql
-- changeset HALODB:1764329234628 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_source_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_source_id.sql:null:1e157c8c9b213df98a00633038cf620bb3c5ef33:create

create index halodb.idx_mpd_pi_source_id on
    halodb.mpd_pi (
        mpd_st_source_id
    );


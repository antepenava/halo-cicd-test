-- liquibase formatted sql
-- changeset HALODB:1764329234563 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_sender_local_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_sender_local_code.sql:null:4e97931dc70945d320e7aa534a1842898dd44797:create

create index halodb.idx_mpd_pi_sender_local_code on
    halodb.mpd_pi (
        sender_local_code
    );


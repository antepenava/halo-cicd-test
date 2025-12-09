-- liquibase formatted sql
-- changeset HALODB:1764329231735 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_last_modified_date.sql:null:111b78e0ccaa404685bc618a47dcf92bae7b642e:create

create index halodb.idx_mpd_pi_last_modified_date on
    halodb.mpd_pi (
        last_modified_date
    );


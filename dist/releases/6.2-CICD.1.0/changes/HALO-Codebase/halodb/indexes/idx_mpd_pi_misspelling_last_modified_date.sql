-- liquibase formatted sql
-- changeset HALODB:1764329233385 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_misspelling_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_misspelling_last_modified_date.sql:null:fe2600393f8b88e2dde45c77c0b1250da1f291e8:create

create index halodb.idx_mpd_pi_misspelling_last_modified_date on
    halodb.mpd_pi_misspelling (
        last_modified_date
    );


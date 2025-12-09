-- liquibase formatted sql
-- changeset HALODB:1764329234820 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_updated_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_updated_date.sql:null:2c58af805a1111ab23d577d5969bfa87dd87d534:create

create index halodb.idx_mpd_pi_updated_date on
    halodb.mpd_pi (
        updated_date
    );


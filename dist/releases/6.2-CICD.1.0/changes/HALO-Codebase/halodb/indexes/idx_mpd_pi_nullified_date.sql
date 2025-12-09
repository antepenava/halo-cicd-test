-- liquibase formatted sql
-- changeset HALODB:1764329234209 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_nullified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_nullified_date.sql:null:844eda987c2ca666e383021f0ffb46490c15704d:create

create index halodb.idx_mpd_pi_nullified_date on
    halodb.mpd_pi (
        nullified_date
    );


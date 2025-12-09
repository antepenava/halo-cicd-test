-- liquibase formatted sql
-- changeset HALODB:1764329233635 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_misspelling_std_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_misspelling_std_name.sql:null:59f15056f13c838e67185504a752927fa3275c3f:create

create index halodb.idx_mpd_pi_misspelling_std_name on
    halodb.mpd_pi_misspelling (
        standard_name
    );


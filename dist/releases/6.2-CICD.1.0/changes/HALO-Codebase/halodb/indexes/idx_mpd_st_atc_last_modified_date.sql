-- liquibase formatted sql
-- changeset HALODB:1764329241076 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_atc_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_atc_last_modified_date.sql:null:173ccc6f69193b640fc733ce7330b0e54e90949e:create

create index halodb.idx_mpd_st_atc_last_modified_date on
    halodb.mpd_st_atc (
        last_modified_date
    );


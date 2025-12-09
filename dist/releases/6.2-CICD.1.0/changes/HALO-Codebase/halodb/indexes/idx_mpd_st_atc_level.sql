-- liquibase formatted sql
-- changeset HALODB:1764329241126 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_atc_level.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_atc_level.sql:null:aa76b2c825f8d2e6cff5d9b91873ea40fef293d7:create

create index halodb.idx_mpd_st_atc_level on
    halodb.mpd_st_atc (
        atc_level
    );


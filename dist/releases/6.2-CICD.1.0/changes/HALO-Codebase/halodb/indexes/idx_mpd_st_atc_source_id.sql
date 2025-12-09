-- liquibase formatted sql
-- changeset HALODB:1764329241224 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_atc_source_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_atc_source_id.sql:null:12f60e63427d55c3ae7f22c7847a203a70413f57:create

create index halodb.idx_mpd_st_atc_source_id on
    halodb.mpd_st_atc (
        mpd_st_source_id
    );


-- liquibase formatted sql
-- changeset HALODB:1764329240727 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_atc_code_desc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_atc_code_desc.sql:null:8f9d6186a520c516acbb9cf543e72bc2b7481e9d:create

create index halodb.idx_mpd_st_atc_code_desc on
    halodb.mpd_st_atc (
        atc_code_desc
    );


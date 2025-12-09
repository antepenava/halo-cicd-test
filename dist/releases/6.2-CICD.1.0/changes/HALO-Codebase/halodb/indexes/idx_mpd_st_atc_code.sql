-- liquibase formatted sql
-- changeset HALODB:1764329240663 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_atc_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_atc_code.sql:null:94ee3c0e2d21be13bbbb8c989d510bf37785b43f:create

create index halodb.idx_mpd_st_atc_code on
    halodb.mpd_st_atc (
        atc_code
    );


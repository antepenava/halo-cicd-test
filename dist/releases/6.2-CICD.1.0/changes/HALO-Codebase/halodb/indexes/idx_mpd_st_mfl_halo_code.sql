-- liquibase formatted sql
-- changeset HALODB:1764329241650 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_mfl_halo_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_mfl_halo_code.sql:null:b0064f1066a1e333415d4fc803fad6f6ca541f05:create

create index halodb.idx_mpd_st_mfl_halo_code on
    halodb.mpd_st_mfl (
        halo_code
    );


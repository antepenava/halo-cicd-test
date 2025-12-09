-- liquibase formatted sql
-- changeset HALODB:1764329242960 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_source_halo_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_source_halo_code.sql:null:d2fd7d24e3a5886232c7593ba5101088c7c3c444:create

create index halodb.idx_mpd_st_source_halo_code on
    halodb.mpd_st_source (
        halo_code
    );


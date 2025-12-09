-- liquibase formatted sql
-- changeset HALODB:1764329240338 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_admin_route_halo_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_admin_route_halo_code.sql:null:aeab42c98986eff16f751bdb1657bb58cfdd5f91:create

create index halodb.idx_mpd_st_admin_route_halo_code on
    halodb.mpd_st_admin_route (
        halo_code
    );


-- liquibase formatted sql
-- changeset HALODB:1764329240399 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_admin_route_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_admin_route_last_modified_date.sql:null:525f632a7387bd657ae2adcb2a92159f785ebe9b:create

create index halodb.idx_mpd_st_admin_route_last_modified_date on
    halodb.mpd_st_admin_route (
        last_modified_date
    );


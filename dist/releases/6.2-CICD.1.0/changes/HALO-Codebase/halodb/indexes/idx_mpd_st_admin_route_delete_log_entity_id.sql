-- liquibase formatted sql
-- changeset HALODB:1764329240140 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_admin_route_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_admin_route_delete_log_entity_id.sql:null:100e686810c4f1ba9130d1e72cfce6fd89317b24:create

create index halodb.idx_mpd_st_admin_route_delete_log_entity_id on
    halodb.mpd_st_admin_route_delete_log (
        entity_id
    );


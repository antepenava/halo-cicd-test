-- liquibase formatted sql
-- changeset HALODB:1764329240275 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_admin_route_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_admin_route_entity_id.sql:null:b32115e28bd79ecf3c36900e27b1e5693c262dbe:create

create index halodb.idx_mpd_st_admin_route_entity_id on
    halodb.mpd_st_admin_route (
        entity_id
    );


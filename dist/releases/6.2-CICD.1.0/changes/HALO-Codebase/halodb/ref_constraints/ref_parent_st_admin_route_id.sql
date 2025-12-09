-- liquibase formatted sql
-- changeset HALODB:1764329637664 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_parent_st_admin_route_id.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_parent_st_admin_route_id.sql:null:fac8711812b2251ec38fa3daffdeb2729e529bee:create

alter table halodb.mpd_st_admin_route
    add constraint ref_parent_st_admin_route_id
        foreign key ( parent_st_admin_route_id )
            references halodb.mpd_st_admin_route ( mpd_st_admin_route_id )
        enable;


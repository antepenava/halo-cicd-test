alter table halodb.mpd_st_admin_route
    add constraint ref_parent_st_admin_route_id
        foreign key ( parent_st_admin_route_id )
            references halodb.mpd_st_admin_route ( mpd_st_admin_route_id )
        enable;


-- sqlcl_snapshot {"hash":"fac8711812b2251ec38fa3daffdeb2729e529bee","type":"REF_CONSTRAINT","name":"REF_PARENT_ST_ADMIN_ROUTE_ID","schemaName":"HALODB","sxml":""}
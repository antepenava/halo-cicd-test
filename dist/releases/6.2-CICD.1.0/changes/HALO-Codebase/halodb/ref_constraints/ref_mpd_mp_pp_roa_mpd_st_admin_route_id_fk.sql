-- liquibase formatted sql
-- changeset HALODB:1764329636588 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_mp_pp_roa_mpd_st_admin_route_id_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_mp_pp_roa_mpd_st_admin_route_id_fk.sql:null:d0c868a35e57b2b9d8c22b14933fa68cf56b21a5:create

alter table halodb.mpd_mp_pp_roa
    add constraint ref_mpd_mp_pp_roa_mpd_st_admin_route_id_fk
        foreign key ( mpd_st_admin_route_id )
            references halodb.mpd_st_admin_route ( mpd_st_admin_route_id )
        enable;


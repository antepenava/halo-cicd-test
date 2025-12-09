-- liquibase formatted sql
-- changeset HALO:1764329084891 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_st_admin_route.sql
-- sqlcl_snapshot src/database/halo/views/vw_st_admin_route.sql:null:d954a2b097b9a81de9a2ca08e4c1fddcb64465b0:create

create or replace force editionable view halo.vw_st_admin_route (
    mpd_st_admin_route_id,
    halo_code,
    term_type_id,
    mpd_st_source_id,
    halo_code_source,
    source_name,
    source_name_slc,
    parent_st_admin_route_id,
    admin_route_name,
    sender_local_code
) as
    select
        lk.mpd_st_admin_route_id,
        lk.halo_code,
        lk.term_type_id,
        lk.mpd_st_source_id,
        src.halo_code         halo_code_source,
        src.source_name,
        src.sender_local_code source_name_slc,
        lk.parent_st_admin_route_id,
        lk.admin_route_name,
        lk.sender_local_code
    from
        halo.mpd_st_admin_route lk
        left join halo.mpd_st_source      src on lk.mpd_st_source_id = src.mpd_st_source_id
    where
        lk.replaced_date is null
        and lk.nullified_date is null
    order by
        upper(admin_route_name);


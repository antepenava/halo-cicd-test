-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329991525 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_st_admin_route.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_st_admin_route.sql:null:75f3324e0e3d13d7d15325646aa8d113e9e8cb80:create

create or replace force editionable view interface_datamart.vw_mpd_st_admin_route (
    mpd_st_admin_route_id,
    term_type_id,
    owner_org_id,
    mpd_st_source_id,
    parent_st_admin_route_id,
    halo_code,
    admin_route_name,
    version_date,
    comment_admroute,
    created_date,
    created_by,
    replaced_date,
    nullified_date,
    deprecated_flag,
    sender_local_code,
    nullified_by,
    replaced_by,
    api_modified_date,
    api_last_modified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_st_admin_route_id,
        src.term_type_id,
        src.owner_org_id,
        src.mpd_st_source_id,
        src.parent_st_admin_route_id,
        src.halo_code,
        src.admin_route_name,
        src.version_date,
        src.comment_admroute,
        src.created_date,
        src.created_by,
        src.replaced_date,
        src.nullified_date,
        src.deprecated_flag,
        src.sender_local_code,
        src.nullified_by,
        src.replaced_by,
        src.api_modified_date,
        src.api_last_modified_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_st_admin_route src;


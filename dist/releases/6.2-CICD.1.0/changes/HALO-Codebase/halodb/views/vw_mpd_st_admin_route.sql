-- liquibase formatted sql
-- changeset HALODB:1764329936476 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_st_admin_route.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_st_admin_route.sql:null:d480e06c63c52e612a7cc3774c6bbc5b84d8df23:create

create or replace force editionable view halodb.vw_mpd_st_admin_route (
    mpd_st_admin_route_id,
    term_type_id,
    halo_code,
    admin_route_name,
    version_date,
    owner_org_id,
    mpd_st_source_id,
    comment_admroute,
    created_date,
    created_by,
    replaced_date,
    nullified_date,
    deprecated_flag,
    sender_local_code,
    nullified_by,
    replaced_by,
    parent_st_admin_route_id,
    last_modified_date,
    api_modified_date,
    api_last_modified_date
) as
    select
        src.mpd_st_admin_route_id,
        src.term_type_id,
        src.halo_code,
        src.admin_route_name,
        src.version_date,
        src.owner_org_id,
        src.mpd_st_source_id,
        src.comment_admroute,
        src.created_date,
        src.created_by,
        src.replaced_date,
        src.nullified_date,
        src.deprecated_flag,
        src.sender_local_code,
        src.nullified_by,
        src.replaced_by,
        src.parent_st_admin_route_id,
        src.last_modified_date,
        src.api_modified_date,
        src.api_last_modified_date
    from
        halodb.mpd_st_admin_route src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


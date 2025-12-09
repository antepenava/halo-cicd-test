-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329975756 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_auth_type.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_auth_type.sql:null:64b53ce37a13cf2c4627f2d4e79bbb5591902c2c:create

create or replace force editionable view interface_datamart.vw_lk_mpd_auth_type (
    auth_type_id,
    coding_scope,
    auth_type_code,
    auth_type_name,
    last_modified_date
) as
    select
        src.lk_mpd_auth_type_id           as auth_type_id,
        src.lk_mpd_auth_type_coding_scope as coding_scope,
        src.lk_mpd_auth_type_code         as auth_type_code,
        src.lk_mpd_auth_type_name         as auth_type_name,
        src.last_modified_date            as last_modified_date
    from
        halodb.vw_lk_mpd_auth_type src;


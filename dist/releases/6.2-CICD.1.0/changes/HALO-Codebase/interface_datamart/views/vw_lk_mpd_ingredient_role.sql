-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329976230 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_ingredient_role.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_ingredient_role.sql:null:9507141889de2fadfedfca94835c390c8721329f:create

create or replace force editionable view interface_datamart.vw_lk_mpd_ingredient_role (
    ingredient_role_id,
    ingredient_role_code,
    ingredient_role_name,
    last_modified_date
) as
    select
        src.lk_mpd_ingredient_role_id   as ingredient_role_id,
        src.lk_mpd_ingredient_role_code as ingredient_role_code,
        src.lk_mpd_ingredient_role_name as ingredient_role_name,
        src.last_modified_date          as last_modified_date
    from
        halodb.vw_lk_mpd_ingredient_role src;


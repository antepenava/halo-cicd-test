-- liquibase formatted sql
-- changeset HALODB:1764329908384 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_user_widgets.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_user_widgets.sql:null:cdc6021ca1a302a4695a7ebfd8e683d4a396acee:create

create or replace force editionable view halodb.vw_gom_user_widgets (
    id,
    user_login_id,
    page_id,
    widget_id,
    hide,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.user_login_id,
        src.page_id,
        src.widget_id,
        src.hide,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_user_widgets src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


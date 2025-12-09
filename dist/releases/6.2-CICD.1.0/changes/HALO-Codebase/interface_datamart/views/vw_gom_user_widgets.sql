-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329969025 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_user_widgets.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_user_widgets.sql:null:1730c9a1814a3fb19b3dd37112813856c40a2240:create

create or replace force editionable view interface_datamart.vw_gom_user_widgets (
    id,
    user_login_id,
    page_id,
    widget_id,
    hide,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.user_login_id,
        src.page_id,
        src.widget_id,
        src.hide,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_user_widgets src;


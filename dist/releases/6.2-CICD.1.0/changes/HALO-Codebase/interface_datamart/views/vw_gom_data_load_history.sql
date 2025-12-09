-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329958924 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_data_load_history.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_data_load_history.sql:null:e59ac0cc86490e2925d170655db3d9b6d20d5310:create

create or replace force editionable view interface_datamart.vw_gom_data_load_history (
    gom_data_load_history_id,
    user_login_id,
    loadid,
    starttime,
    endtime,
    status,
    inserted,
    updated,
    deleted,
    failed,
    template,
    source_rowid
) as
    select
        src.gom_data_load_history_id,
        src.user_login_id,
        src.loadid,
        src.starttime,
        src.endtime,
        src.status,
        src.inserted,
        src.updated,
        src.deleted,
        src.failed,
        src.template,
        src.rowid as source_rowid
    from
        halodb.vw_gom_data_load_history src;


-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329967793 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_search_configuration.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_search_configuration.sql:null:50f13260d2375e82df2adadc2860918f8ce43b5c:create

create or replace force editionable view interface_datamart.vw_gom_search_configuration (
    config_id,
    gom_search_configuration_id,
    user_login_id,
    config_name,
    keyword,
    modified,
    operator,
    operator_post,
    operator_post_andor,
    operator_pre,
    sorting,
    value,
    last_modified_date,
    source_rowid
) as
    select
        src.config_id,
        src.config_group_id as gom_search_configuration_id,
        src.user_login_id,
        src.config_name,
        src.keyword,
        src.modified,
        src.operator,
        src.operator_post,
        src.operator_post_andor,
        src.operator_pre,
        src.sorting,
        src.value,
        src.last_modified_date,
        src.rowid           as source_rowid
    from
        halodb.vw_gom_search_configuration src;


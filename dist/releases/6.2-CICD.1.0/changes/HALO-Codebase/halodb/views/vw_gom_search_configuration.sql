-- liquibase formatted sql
-- changeset HALODB:1764329906981 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_search_configuration.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_search_configuration.sql:null:f6d0c25e73243e2f9d93f46706c09056efadd71b:create

create or replace force editionable view halodb.vw_gom_search_configuration (
    config_id,
    operator_pre,
    keyword,
    operator,
    value,
    operator_post,
    operator_post_andor,
    sorting,
    user_login_id,
    config_name,
    config_group_id,
    modified,
    last_modified_date,
    entity_id
) as
    select
        config_id,
        operator_pre,
        keyword,
        operator,
        value,
        operator_post,
        operator_post_andor,
        sorting,
        user_login_id,
        config_name,
        config_group_id,
        modified,
        last_modified_date,
        src.entity_id
    from
        halodb.gom_search_configuration src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- liquibase formatted sql
-- changeset HALODB:1764329902296 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_my_entities.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_my_entities.sql:null:78df657d167ed5125f2715e7a3c68c26d1248f9d:create

create or replace force editionable view halodb.vw_gom_my_entities (
    entity_id,
    entity_name,
    user_id,
    user_orgentity_id
) as
    select
        usr.entity_id,
        ten.entity_name,
        usr.user_id,
        usr.user_orgentity_id
    from
        halodb.gom_user_entities usr,
        halodb.gom_halo_entities ten
    where
            usr.entity_id = ten.entity_id
        and usr.nullified_date is null
        and usr.user_id = (
            select
                user_id
            from
                gom_users
            where
                upper(user_login_id) = upper(sys_context('APEX$SESSION', 'APP_USER'))
        );


-- liquibase formatted sql
-- changeset HALODB:1764329908903 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_users_entity.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_users_entity.sql:null:a6726cef5ae07c5455dbb142fd4e4006999bebab:create

create or replace force editionable view halodb.vw_gom_users_entity (
    user_login_id,
    entity_id
) as
    select
        user_login_id,
        entity_id
    from
        halodb.gom_users src;


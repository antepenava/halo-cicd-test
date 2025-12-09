-- liquibase formatted sql
-- changeset HALODB:1764329099087 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_users_in_groups_con.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_users_in_groups_con.sql:null:eafa1321b70371c96f848fc5365954391810f945:create

create unique index halodb.gom_users_in_groups_con on
    halodb.gom_users_in_groups (
        users_in_groups_user_id,
        users_in_groups_usergroup_id,
        users_in_groups_territory,
        entity_id
    );


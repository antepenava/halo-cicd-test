-- liquibase formatted sql
-- changeset HALODB:1764329099018 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_usergroups_con.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_usergroups_con.sql:null:615278680676b98a89c302d03f7dd0577aceaec2:create

create unique index halodb.gom_usergroups_con on
    halodb.gom_usergroups (
        usergroup_name,
        entity_id
    );


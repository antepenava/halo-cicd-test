-- liquibase formatted sql
-- changeset HALODB:1764246581227 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_my_entities.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_my_entities.sql:null:9176a96a1e5ec00773a8f058a1c597799bf9b3c3:create

grant delete on halodb.vw_gom_my_entities to halo;

grant insert on halodb.vw_gom_my_entities to halo;

grant select on halodb.vw_gom_my_entities to halo with grant option;

grant select on halodb.vw_gom_my_entities to interface_datamart with grant option;

grant update on halodb.vw_gom_my_entities to halo;


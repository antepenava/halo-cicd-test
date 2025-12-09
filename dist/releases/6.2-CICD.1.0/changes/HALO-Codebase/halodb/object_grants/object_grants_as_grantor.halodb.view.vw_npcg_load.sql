-- liquibase formatted sql
-- changeset HALODB:1764246599436 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_npcg_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_npcg_load.sql:null:2d22a0d443f5b1ffb4b549bb068049ec39d91838:create

grant delete on halodb.vw_npcg_load to halo;

grant insert on halodb.vw_npcg_load to halo;

grant select on halodb.vw_npcg_load to halo;

grant select on halodb.vw_npcg_load to interface_datamart with grant option;

grant update on halodb.vw_npcg_load to halo;


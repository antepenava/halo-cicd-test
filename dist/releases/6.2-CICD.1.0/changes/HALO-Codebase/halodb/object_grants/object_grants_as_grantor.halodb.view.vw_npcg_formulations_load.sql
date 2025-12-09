-- liquibase formatted sql
-- changeset HALODB:1764246599402 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_npcg_formulations_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_npcg_formulations_load.sql:null:d5afeb49726a942c7d6f8b85fc9ea7dbb21cabf8:create

grant delete on halodb.vw_npcg_formulations_load to halo;

grant insert on halodb.vw_npcg_formulations_load to halo;

grant select on halodb.vw_npcg_formulations_load to halo;

grant select on halodb.vw_npcg_formulations_load to interface_datamart with grant option;

grant update on halodb.vw_npcg_formulations_load to halo;


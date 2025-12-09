-- liquibase formatted sql
-- changeset HALODB:1764246579717 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_halo_all_entity_ids.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_halo_all_entity_ids.sql:null:3482c7b98a8e43fb6ca6138d1bbf715f416038ff:create

grant delete on halodb.vw_gom_halo_all_entity_ids to halo;

grant insert on halodb.vw_gom_halo_all_entity_ids to halo;

grant select on halodb.vw_gom_halo_all_entity_ids to halo with grant option;

grant select on halodb.vw_gom_halo_all_entity_ids to interface_datamart with grant option;

grant update on halodb.vw_gom_halo_all_entity_ids to halo;


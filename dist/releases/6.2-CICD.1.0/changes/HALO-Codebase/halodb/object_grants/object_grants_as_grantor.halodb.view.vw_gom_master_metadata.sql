-- liquibase formatted sql
-- changeset HALODB:1764246580870 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_master_metadata.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_master_metadata.sql:null:4761d16493356b6da582927779136aa0de86af63:create

grant delete on halodb.vw_gom_master_metadata to halo;

grant insert on halodb.vw_gom_master_metadata to halo;

grant select on halodb.vw_gom_master_metadata to halo with grant option;

grant select on halodb.vw_gom_master_metadata to interface_datamart with grant option;

grant update on halodb.vw_gom_master_metadata to halo;


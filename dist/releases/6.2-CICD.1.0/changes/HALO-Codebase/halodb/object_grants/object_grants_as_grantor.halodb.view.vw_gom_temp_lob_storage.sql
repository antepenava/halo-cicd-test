-- liquibase formatted sql
-- changeset HALODB:1764246583810 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_temp_lob_storage.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_temp_lob_storage.sql:null:0ec064bfa583287fb4df3d0a8ac70f6fbb27253c:create

grant delete on halodb.vw_gom_temp_lob_storage to halo;

grant insert on halodb.vw_gom_temp_lob_storage to halo;

grant select on halodb.vw_gom_temp_lob_storage to halo with grant option;

grant select on halodb.vw_gom_temp_lob_storage to interface_datamart with grant option;

grant update on halodb.vw_gom_temp_lob_storage to halo;


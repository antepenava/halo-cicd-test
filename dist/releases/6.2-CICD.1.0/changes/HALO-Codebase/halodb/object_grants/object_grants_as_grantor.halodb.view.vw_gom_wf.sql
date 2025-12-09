-- liquibase formatted sql
-- changeset HALODB:1764246584624 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_wf.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_wf.sql:null:cf805d51564f4b26187e8f06bb17a2bd285cf756:create

grant delete on halodb.vw_gom_wf to halo;

grant insert on halodb.vw_gom_wf to halo;

grant select on halodb.vw_gom_wf to halo with grant option;

grant select on halodb.vw_gom_wf to interface_datamart with grant option;

grant update on halodb.vw_gom_wf to halo;


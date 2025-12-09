-- liquibase formatted sql
-- changeset HALODB:1764246595541 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_reporter_details.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_reporter_details.sql:null:9f205c587fd4ce4d44d73a2fc4e37e63bca2dd0a:create

grant delete on halodb.vw_mir_reporter_details to halo;

grant insert on halodb.vw_mir_reporter_details to halo;

grant select on halodb.vw_mir_reporter_details to halo with grant option;

grant select on halodb.vw_mir_reporter_details to interface_datamart with grant option;

grant update on halodb.vw_mir_reporter_details to halo;


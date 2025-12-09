-- liquibase formatted sql
-- changeset HALODB:1764246593061 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_contact_info_reporter.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_contact_info_reporter.sql:null:f555e0107b7253976645d8fffa741e13d27ec00e:create

grant delete on halodb.vw_mir_contact_info_reporter to halo;

grant insert on halodb.vw_mir_contact_info_reporter to halo;

grant select on halodb.vw_mir_contact_info_reporter to halo with grant option;

grant select on halodb.vw_mir_contact_info_reporter to interface_datamart with grant option;

grant update on halodb.vw_mir_contact_info_reporter to halo;


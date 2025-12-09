-- liquibase formatted sql
-- changeset HALODB:1764246592895 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_clinical_event_info.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_clinical_event_info.sql:null:1eb00301138cb6eed4bbbbd568bccf2ff130b604:create

grant delete on halodb.vw_mir_clinical_event_info to halo;

grant insert on halodb.vw_mir_clinical_event_info to halo;

grant select on halodb.vw_mir_clinical_event_info to halo with grant option;

grant select on halodb.vw_mir_clinical_event_info to interface_datamart with grant option;

grant update on halodb.vw_mir_clinical_event_info to halo;


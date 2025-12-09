-- liquibase formatted sql
-- changeset HALODB:1764246592975 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_clinical_event_info_code_choice_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_clinical_event_info_code_choice_delete_log.sql:null:4aaddb335a57aba17983197c8c5cc5c990c3768a:create

grant delete on halodb.vw_mir_clinical_event_info_code_choice_delete_log to halo;

grant insert on halodb.vw_mir_clinical_event_info_code_choice_delete_log to halo;

grant select on halodb.vw_mir_clinical_event_info_code_choice_delete_log to halo with grant option;

grant select on halodb.vw_mir_clinical_event_info_code_choice_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_clinical_event_info_code_choice_delete_log to halo;


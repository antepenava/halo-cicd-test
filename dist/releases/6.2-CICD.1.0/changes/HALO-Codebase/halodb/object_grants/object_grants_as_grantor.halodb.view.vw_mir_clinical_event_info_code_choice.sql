-- liquibase formatted sql
-- changeset HALODB:1764246592934 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_clinical_event_info_code_choice.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_clinical_event_info_code_choice.sql:null:01d40c6efb403c483cf8b7f052f5a7ad9d399568:create

grant delete on halodb.vw_mir_clinical_event_info_code_choice to halo;

grant insert on halodb.vw_mir_clinical_event_info_code_choice to halo;

grant select on halodb.vw_mir_clinical_event_info_code_choice to halo with grant option;

grant select on halodb.vw_mir_clinical_event_info_code_choice to interface_datamart with grant option;

grant update on halodb.vw_mir_clinical_event_info_code_choice to halo;


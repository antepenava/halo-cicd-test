-- liquibase formatted sql
-- changeset HALODB:1764246595071 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_patient_info_code_choice_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_patient_info_code_choice_delete_log.sql:null:7a5a4b58766f48dea67af48c6bcf804a67ef2eac:create

grant delete on halodb.vw_mir_patient_info_code_choice_delete_log to halo;

grant insert on halodb.vw_mir_patient_info_code_choice_delete_log to halo;

grant select on halodb.vw_mir_patient_info_code_choice_delete_log to halo with grant option;

grant select on halodb.vw_mir_patient_info_code_choice_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_patient_info_code_choice_delete_log to halo;


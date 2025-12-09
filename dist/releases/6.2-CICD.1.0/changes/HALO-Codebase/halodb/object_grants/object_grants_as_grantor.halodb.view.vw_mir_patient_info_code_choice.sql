-- liquibase formatted sql
-- changeset HALODB:1764246595021 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_patient_info_code_choice.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_patient_info_code_choice.sql:null:c3ce8eff98e57175fc3a769095554693e3016f81:create

grant delete on halodb.vw_mir_patient_info_code_choice to halo;

grant insert on halodb.vw_mir_patient_info_code_choice to halo;

grant select on halodb.vw_mir_patient_info_code_choice to halo with grant option;

grant select on halodb.vw_mir_patient_info_code_choice to interface_datamart with grant option;

grant update on halodb.vw_mir_patient_info_code_choice to halo;


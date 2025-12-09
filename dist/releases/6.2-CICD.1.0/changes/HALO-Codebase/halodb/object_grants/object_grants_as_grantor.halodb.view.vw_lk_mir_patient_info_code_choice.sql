-- liquibase formatted sql
-- changeset HALODB:1764246588377 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_patient_info_code_choice.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_patient_info_code_choice.sql:null:22db217f4828bfb14ed09a1b4c66471c0d9437e3:create

grant delete on halodb.vw_lk_mir_patient_info_code_choice to halo;

grant insert on halodb.vw_lk_mir_patient_info_code_choice to halo;

grant select on halodb.vw_lk_mir_patient_info_code_choice to halo with grant option;

grant select on halodb.vw_lk_mir_patient_info_code_choice to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_patient_info_code_choice to halo;


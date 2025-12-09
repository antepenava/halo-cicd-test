-- liquibase formatted sql
-- changeset HALODB:1764246594983 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_patient_info.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_patient_info.sql:null:377eba2bef5772cb3929e3d0fea35c76ecdcd414:create

grant delete on halodb.vw_mir_patient_info to halo;

grant insert on halodb.vw_mir_patient_info to halo;

grant select on halodb.vw_mir_patient_info to halo with grant option;

grant select on halodb.vw_mir_patient_info to interface_datamart with grant option;

grant update on halodb.vw_mir_patient_info to halo;


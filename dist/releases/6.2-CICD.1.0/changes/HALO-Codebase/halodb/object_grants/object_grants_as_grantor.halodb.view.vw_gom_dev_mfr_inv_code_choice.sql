-- liquibase formatted sql
-- changeset HALODB:1764246575518 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_dev_mfr_inv_code_choice.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_dev_mfr_inv_code_choice.sql:null:646c786d594f9677bf70f08fc30c6848bf0acec3:create

grant delete on halodb.vw_gom_dev_mfr_inv_code_choice to halo;

grant insert on halodb.vw_gom_dev_mfr_inv_code_choice to halo;

grant select on halodb.vw_gom_dev_mfr_inv_code_choice to halo;

grant select on halodb.vw_gom_dev_mfr_inv_code_choice to interface_datamart with grant option;

grant update on halodb.vw_gom_dev_mfr_inv_code_choice to halo;


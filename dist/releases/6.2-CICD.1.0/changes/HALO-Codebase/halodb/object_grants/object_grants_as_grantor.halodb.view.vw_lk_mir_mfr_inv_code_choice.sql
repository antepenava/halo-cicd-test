-- liquibase formatted sql
-- changeset HALODB:1764246588268 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_mfr_inv_code_choice.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_mfr_inv_code_choice.sql:null:eb28e03a596b85611d0e90e90095cdb249abcf77:create

grant delete on halodb.vw_lk_mir_mfr_inv_code_choice to halo;

grant insert on halodb.vw_lk_mir_mfr_inv_code_choice to halo;

grant select on halodb.vw_lk_mir_mfr_inv_code_choice to halo with grant option;

grant select on halodb.vw_lk_mir_mfr_inv_code_choice to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_mfr_inv_code_choice to halo;


-- liquibase formatted sql
-- changeset HALODB:1764246594492 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_mfr_inv_code_choice.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_mfr_inv_code_choice.sql:null:b5967d2b4be630f5410bc956af20b32087368985:create

grant delete on halodb.vw_mir_mfr_inv_code_choice to halo;

grant insert on halodb.vw_mir_mfr_inv_code_choice to halo;

grant select on halodb.vw_mir_mfr_inv_code_choice to halo with grant option;

grant select on halodb.vw_mir_mfr_inv_code_choice to interface_datamart with grant option;

grant update on halodb.vw_mir_mfr_inv_code_choice to halo;


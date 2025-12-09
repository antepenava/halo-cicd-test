-- liquibase formatted sql
-- changeset HALODB:1764246582956 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_risk_x_rmm.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_risk_x_rmm.sql:null:e3c858270ee398e36260a8f09faaf676e02fe9ca:create

grant delete on halodb.vw_gom_risk_x_rmm to halo;

grant insert on halodb.vw_gom_risk_x_rmm to halo;

grant select on halodb.vw_gom_risk_x_rmm to halo with grant option;

grant select on halodb.vw_gom_risk_x_rmm to interface_datamart with grant option;

grant update on halodb.vw_gom_risk_x_rmm to halo;


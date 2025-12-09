-- liquibase formatted sql
-- changeset HALODB:1764246573944 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_agreement_x_org_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_agreement_x_org_delete_log.sql:null:13e1cc435709581fdfc955eff7ba61b020f0bfe7:create

grant delete on halodb.vw_gom_agreement_x_org_delete_log to halo;

grant insert on halodb.vw_gom_agreement_x_org_delete_log to halo;

grant select on halodb.vw_gom_agreement_x_org_delete_log to halo with grant option;

grant select on halodb.vw_gom_agreement_x_org_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_agreement_x_org_delete_log to halo;


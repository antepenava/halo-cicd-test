-- liquibase formatted sql
-- changeset HALODB:1764246573908 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_agreement_x_org.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_agreement_x_org.sql:null:34dff2ee1d2b95fe189dc45a5f49ba9ead149119:create

grant delete on halodb.vw_gom_agreement_x_org to halo;

grant insert on halodb.vw_gom_agreement_x_org to halo;

grant select on halodb.vw_gom_agreement_x_org to halo with grant option;

grant select on halodb.vw_gom_agreement_x_org to interface_datamart with grant option;

grant update on halodb.vw_gom_agreement_x_org to halo;


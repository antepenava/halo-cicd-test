-- liquibase formatted sql
-- changeset HALODB:1764325002976 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_device.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_g_k_device.sql:null:c2fe186723842441dc713ab66ba6e9d5a7cea990:create

grant delete on halodb.vw_gom_e2br3_g_k_device to halo;

grant insert on halodb.vw_gom_e2br3_g_k_device to halo;

grant select on halodb.vw_gom_e2br3_g_k_device to halo with grant option;

grant select on halodb.vw_gom_e2br3_g_k_device to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2br3_g_k_device to utplsql3;

grant update on halodb.vw_gom_e2br3_g_k_device to halo;


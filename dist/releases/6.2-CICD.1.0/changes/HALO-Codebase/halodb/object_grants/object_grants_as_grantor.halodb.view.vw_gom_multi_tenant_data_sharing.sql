-- liquibase formatted sql
-- changeset HALODB:1764246581178 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_multi_tenant_data_sharing.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_multi_tenant_data_sharing.sql:null:f4f62213a9b42f56f7eacfe9478bc44cee569281:create

grant delete on halodb.vw_gom_multi_tenant_data_sharing to halo;

grant insert on halodb.vw_gom_multi_tenant_data_sharing to halo;

grant select on halodb.vw_gom_multi_tenant_data_sharing to halo with grant option;

grant select on halodb.vw_gom_multi_tenant_data_sharing to interface_datamart with grant option;

grant update on halodb.vw_gom_multi_tenant_data_sharing to halo;


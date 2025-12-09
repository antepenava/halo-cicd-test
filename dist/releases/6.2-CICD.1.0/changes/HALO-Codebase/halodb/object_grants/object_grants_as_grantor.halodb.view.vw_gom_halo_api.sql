-- liquibase formatted sql
-- changeset HALODB:1764246579764 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_halo_api.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_halo_api.sql:null:73df0105d68771bd40c4659a1c7f203dbceb5cb2:create

grant delete on halodb.vw_gom_halo_api to halo;

grant insert on halodb.vw_gom_halo_api to halo;

grant select on halodb.vw_gom_halo_api to halo with grant option;

grant select on halodb.vw_gom_halo_api to interface_datamart with grant option;

grant update on halodb.vw_gom_halo_api to halo;


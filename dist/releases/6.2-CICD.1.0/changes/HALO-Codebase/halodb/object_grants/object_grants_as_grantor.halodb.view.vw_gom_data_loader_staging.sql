-- liquibase formatted sql
-- changeset HALODB:1764246575298 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_data_loader_staging.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_data_loader_staging.sql:null:909de9b1c53a49427a88ce95549aa72212a1aef6:create

grant delete on halodb.vw_gom_data_loader_staging to halo;

grant insert on halodb.vw_gom_data_loader_staging to halo;

grant select on halodb.vw_gom_data_loader_staging to halo with grant option;

grant select on halodb.vw_gom_data_loader_staging to interface_datamart with grant option;

grant update on halodb.vw_gom_data_loader_staging to halo;


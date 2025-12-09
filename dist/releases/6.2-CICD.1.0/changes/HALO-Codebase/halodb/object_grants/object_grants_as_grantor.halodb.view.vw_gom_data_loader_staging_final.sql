-- liquibase formatted sql
-- changeset HALODB:1764246575336 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_data_loader_staging_final.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_data_loader_staging_final.sql:null:b7c4e7358e11aedda1064950428df6787da2aa30:create

grant delete on halodb.vw_gom_data_loader_staging_final to halo;

grant insert on halodb.vw_gom_data_loader_staging_final to halo;

grant select on halodb.vw_gom_data_loader_staging_final to halo with grant option;

grant select on halodb.vw_gom_data_loader_staging_final to interface_datamart with grant option;

grant update on halodb.vw_gom_data_loader_staging_final to halo;


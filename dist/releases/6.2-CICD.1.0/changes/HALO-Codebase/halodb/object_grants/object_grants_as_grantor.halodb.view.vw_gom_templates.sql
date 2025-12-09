-- liquibase formatted sql
-- changeset HALODB:1764246583933 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_templates.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_templates.sql:null:1a8848667eec3085580dc1e2a773a9530857bcdc:create

grant delete on halodb.vw_gom_templates to halo;

grant insert on halodb.vw_gom_templates to halo;

grant select on halodb.vw_gom_templates to halo with grant option;

grant select on halodb.vw_gom_templates to interface_datamart with grant option;

grant update on halodb.vw_gom_templates to halo;


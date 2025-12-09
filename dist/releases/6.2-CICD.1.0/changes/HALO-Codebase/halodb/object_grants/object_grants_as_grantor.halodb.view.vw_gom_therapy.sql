-- liquibase formatted sql
-- changeset HALODB:1764246584099 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_therapy.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_therapy.sql:null:6becd77710975ed5f982019950dc96797ebca444:create

grant delete on halodb.vw_gom_therapy to halo;

grant insert on halodb.vw_gom_therapy to halo;

grant select on halodb.vw_gom_therapy to halo with grant option;

grant select on halodb.vw_gom_therapy to interface_datamart with grant option;

grant update on halodb.vw_gom_therapy to halo;


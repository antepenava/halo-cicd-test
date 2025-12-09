-- liquibase formatted sql
-- changeset HALODB:1764246600833 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_translations.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_translations.sql:null:c8d47562f0d270902d666428eb6bdf851bd6b8b3:create

grant delete on halodb.vw_translations to halo;

grant insert on halodb.vw_translations to halo;

grant select on halodb.vw_translations to halo with grant option;

grant select on halodb.vw_translations to interface_datamart with grant option;

grant update on halodb.vw_translations to halo;


-- liquibase formatted sql
-- changeset HALODB:1764246587666 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_language_iso2.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_language_iso2.sql:null:651fdc272e79cbdbd2effc4c0a2933656a082bef:create

grant delete on halodb.vw_lk_language_iso2 to halo;

grant insert on halodb.vw_lk_language_iso2 to halo;

grant select on halodb.vw_lk_language_iso2 to halo;

grant select on halodb.vw_lk_language_iso2 to interface_datamart with grant option;

grant update on halodb.vw_lk_language_iso2 to halo;


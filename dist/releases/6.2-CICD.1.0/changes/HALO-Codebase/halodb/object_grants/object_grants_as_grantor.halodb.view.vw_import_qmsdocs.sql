-- liquibase formatted sql
-- changeset HALODB:1764246587407 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_import_qmsdocs.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_import_qmsdocs.sql:null:9773f6d5bb1144f37e5d401b4d86ba1b9b859ef7:create

grant delete on halodb.vw_import_qmsdocs to halo;

grant insert on halodb.vw_import_qmsdocs to halo;

grant select on halodb.vw_import_qmsdocs to halo with grant option;

grant select on halodb.vw_import_qmsdocs to interface_datamart with grant option;

grant update on halodb.vw_import_qmsdocs to halo;


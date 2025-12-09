-- liquibase formatted sql
-- changeset HALODB:1764246573090 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_dimension_import_failure.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_dimension_import_failure.sql:null:1304d7981898b687013387c07a4f804bc10f8e1c:create

grant delete on halodb.vw_dimension_import_failure to halo;

grant insert on halodb.vw_dimension_import_failure to halo;

grant select on halodb.vw_dimension_import_failure to halo with grant option;

grant select on halodb.vw_dimension_import_failure to interface_datamart with grant option;

grant update on halodb.vw_dimension_import_failure to halo;


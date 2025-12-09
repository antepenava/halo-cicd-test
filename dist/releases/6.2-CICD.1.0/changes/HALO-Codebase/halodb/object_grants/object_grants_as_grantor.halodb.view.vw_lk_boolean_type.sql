-- liquibase formatted sql
-- changeset HALODB:1764246587600 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_boolean_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_boolean_type.sql:null:2910fee4ee18846bb76a36375c2bcb24b96cddaa:create

grant delete on halodb.vw_lk_boolean_type to halo;

grant insert on halodb.vw_lk_boolean_type to halo;

grant select on halodb.vw_lk_boolean_type to halo with grant option;

grant select on halodb.vw_lk_boolean_type to interface_datamart with grant option;

grant update on halodb.vw_lk_boolean_type to halo;


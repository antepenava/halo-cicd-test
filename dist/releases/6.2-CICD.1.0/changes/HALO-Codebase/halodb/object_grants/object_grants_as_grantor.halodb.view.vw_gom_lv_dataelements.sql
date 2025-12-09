-- liquibase formatted sql
-- changeset HALODB:1764246580388 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_lv_dataelements.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_lv_dataelements.sql:null:b803827d54e9c9ed061effd0eaf2bbc927dea42b:create

grant select on halodb.vw_gom_lv_dataelements to interface_datamart with grant option;


-- liquibase formatted sql
-- changeset HALODB:1764246580435 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_lv_dataelements_visibility.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_lv_dataelements_visibility.sql:null:b94af71f009c39757ad6337910a01446e34a8692:create

grant select on halodb.vw_gom_lv_dataelements_visibility to interface_datamart with grant option;


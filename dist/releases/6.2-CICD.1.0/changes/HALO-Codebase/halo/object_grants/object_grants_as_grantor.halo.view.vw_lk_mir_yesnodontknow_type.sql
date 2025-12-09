-- liquibase formatted sql
-- changeset HALO:1764246160826 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.view.vw_lk_mir_yesnodontknow_type.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.view.vw_lk_mir_yesnodontknow_type.sql:null:0296ab740010579f7cebd4eafab80b89be4e6937:create

grant select on halo.vw_lk_mir_yesnodontknow_type to interface_datamart;


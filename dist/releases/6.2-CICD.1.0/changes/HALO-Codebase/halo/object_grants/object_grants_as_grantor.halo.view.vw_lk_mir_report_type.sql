-- liquibase formatted sql
-- changeset HALO:1764246160743 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.view.vw_lk_mir_report_type.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.view.vw_lk_mir_report_type.sql:null:96a682833b83496001a450d5014f7288a86acaab:create

grant select on halo.vw_lk_mir_report_type to interface_datamart;


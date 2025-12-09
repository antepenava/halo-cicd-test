-- liquibase formatted sql
-- changeset HALODB:1764246579907 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_icsr_case_cleanup_list.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_icsr_case_cleanup_list.sql:null:4b7ceb0f4c5c7e8f9982c68990e6e43bb5ea7954:create

grant delete on halodb.vw_gom_icsr_case_cleanup_list to halo;

grant insert on halodb.vw_gom_icsr_case_cleanup_list to halo;

grant select on halodb.vw_gom_icsr_case_cleanup_list to halo with grant option;

grant select on halodb.vw_gom_icsr_case_cleanup_list to interface_datamart with grant option;

grant update on halodb.vw_gom_icsr_case_cleanup_list to halo;


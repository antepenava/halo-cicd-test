-- liquibase formatted sql
-- changeset HALODB:1764246586462 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_icsr_case_cleanup_list.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_icsr_case_cleanup_list.sql:null:03dc23f166b0e6b91ca7125e5936b7dcf680b7f0:create

grant delete on halodb.vw_icsr_case_cleanup_list to halo;

grant insert on halodb.vw_icsr_case_cleanup_list to halo;

grant select on halodb.vw_icsr_case_cleanup_list to halo with grant option;

grant select on halodb.vw_icsr_case_cleanup_list to interface_datamart with grant option;

grant update on halodb.vw_icsr_case_cleanup_list to halo;


-- liquibase formatted sql
-- changeset HALODB:1764325005963 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_child.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_child.sql:null:a3ea2917a0995cd1655b37a10079e0cbf8931540:create

grant delete on halodb.vw_gom_process_child to halo;

grant insert on halodb.vw_gom_process_child to halo;

grant select on halodb.vw_gom_process_child to halo with grant option;

grant select on halodb.vw_gom_process_child to interface_datamart with grant option;

-- grant select on halodb.vw_gom_process_child to utplsql3;

grant update on halodb.vw_gom_process_child to halo;


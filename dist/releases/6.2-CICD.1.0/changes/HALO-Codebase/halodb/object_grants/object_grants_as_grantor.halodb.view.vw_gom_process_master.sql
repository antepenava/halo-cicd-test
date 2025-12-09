-- liquibase formatted sql
-- changeset HALODB:1764325006194 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_master.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_master.sql:null:7dcee1235979f26d01188fab46ebcd388815fc6d:create

grant delete on halodb.vw_gom_process_master to halo;

grant insert on halodb.vw_gom_process_master to halo;

grant select on halodb.vw_gom_process_master to halo with grant option;

grant select on halodb.vw_gom_process_master to interface_datamart with grant option;

-- grant select on halodb.vw_gom_process_master to utplsql3;

grant update on halodb.vw_gom_process_master to halo;


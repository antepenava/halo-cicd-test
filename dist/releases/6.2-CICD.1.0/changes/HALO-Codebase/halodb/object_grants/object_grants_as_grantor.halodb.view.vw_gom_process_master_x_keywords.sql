-- liquibase formatted sql
-- changeset HALODB:1764325006542 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_master_x_keywords.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_master_x_keywords.sql:null:db35299226a00ec7839cf8a61e9677e045c005a0:create

grant delete on halodb.vw_gom_process_master_x_keywords to halo;

grant insert on halodb.vw_gom_process_master_x_keywords to halo;

grant select on halodb.vw_gom_process_master_x_keywords to halo with grant option;

grant select on halodb.vw_gom_process_master_x_keywords to interface_datamart with grant option;

-- grant select on halodb.vw_gom_process_master_x_keywords to utplsql3;

grant update on halodb.vw_gom_process_master_x_keywords to halo;


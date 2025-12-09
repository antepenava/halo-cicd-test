-- liquibase formatted sql
-- changeset HALODB:1764325006758 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_master_x_territory.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_master_x_territory.sql:null:dfa949019c437209e9cf5c44d360abdaf808473d:create

grant delete on halodb.vw_gom_process_master_x_territory to halo;

grant insert on halodb.vw_gom_process_master_x_territory to halo;

grant select on halodb.vw_gom_process_master_x_territory to halo with grant option;

grant select on halodb.vw_gom_process_master_x_territory to interface_datamart with grant option;

-- grant select on halodb.vw_gom_process_master_x_territory to utplsql3;

grant update on halodb.vw_gom_process_master_x_territory to halo;


-- liquibase formatted sql
-- changeset HALODB:1764246575183 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_data_load_history.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_data_load_history.sql:null:985ebf505b21081a37db606c1fb5fe5195f48dc9:create

grant delete on halodb.vw_gom_data_load_history to halo;

grant insert on halodb.vw_gom_data_load_history to halo;

grant select on halodb.vw_gom_data_load_history to halo with grant option;

grant select on halodb.vw_gom_data_load_history to interface_datamart with grant option;

grant update on halodb.vw_gom_data_load_history to halo;


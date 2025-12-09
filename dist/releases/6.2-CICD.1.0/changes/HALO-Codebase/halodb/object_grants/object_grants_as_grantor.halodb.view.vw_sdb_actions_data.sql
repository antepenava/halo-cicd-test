-- liquibase formatted sql
-- changeset HALODB:1764246599890 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_sdb_actions_data.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_sdb_actions_data.sql:null:a0c7d3244a0be52a06060495ba7f354e469ba872:create

grant delete on halodb.vw_sdb_actions_data to halo;

grant insert on halodb.vw_sdb_actions_data to halo;

grant select on halodb.vw_sdb_actions_data to halo with grant option;

grant select on halodb.vw_sdb_actions_data to interface_datamart with grant option;

grant update on halodb.vw_sdb_actions_data to halo;


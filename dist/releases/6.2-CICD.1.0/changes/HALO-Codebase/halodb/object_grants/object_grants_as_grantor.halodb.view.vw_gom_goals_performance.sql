-- liquibase formatted sql
-- changeset HALODB:1764246579667 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_goals_performance.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_goals_performance.sql:null:930412b488ee51979240b881732f560296bde2bd:create

grant delete on halodb.vw_gom_goals_performance to halo;

grant insert on halodb.vw_gom_goals_performance to halo;

grant select on halodb.vw_gom_goals_performance to halo with grant option;

grant select on halodb.vw_gom_goals_performance to interface_datamart with grant option;

grant update on halodb.vw_gom_goals_performance to halo;


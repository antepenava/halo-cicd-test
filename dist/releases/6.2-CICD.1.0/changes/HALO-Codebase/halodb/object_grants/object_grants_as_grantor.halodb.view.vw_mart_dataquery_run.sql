-- liquibase formatted sql
-- changeset HALODB:1764246590072 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mart_dataquery_run.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mart_dataquery_run.sql:null:4e6c2d29567b7da9d56e0c19a4e6799c94c4b7fc:create

grant delete on halodb.vw_mart_dataquery_run to halo;

grant insert on halodb.vw_mart_dataquery_run to halo;

grant select on halodb.vw_mart_dataquery_run to halo with grant option;

grant select on halodb.vw_mart_dataquery_run to interface_datamart with grant option;

grant update on halodb.vw_mart_dataquery_run to halo;


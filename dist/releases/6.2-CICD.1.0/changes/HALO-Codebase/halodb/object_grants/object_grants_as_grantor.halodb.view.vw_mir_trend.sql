-- liquibase formatted sql
-- changeset HALODB:1764246595928 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_trend.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_trend.sql:null:d84d16e1fa5b8b0de6f2ebf7142ae44789385c23:create

grant delete on halodb.vw_mir_trend to halo;

grant insert on halodb.vw_mir_trend to halo;

grant select on halodb.vw_mir_trend to halo with grant option;

grant select on halodb.vw_mir_trend to interface_datamart with grant option;

grant update on halodb.vw_mir_trend to halo;


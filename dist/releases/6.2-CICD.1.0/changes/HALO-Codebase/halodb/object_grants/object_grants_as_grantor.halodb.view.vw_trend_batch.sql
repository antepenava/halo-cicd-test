-- liquibase formatted sql
-- changeset HALODB:1764246600886 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_trend_batch.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_trend_batch.sql:null:a4f7da65542329981730276c594cf079cb04ff18:create

grant delete on halodb.vw_trend_batch to halo;

grant insert on halodb.vw_trend_batch to halo;

grant select on halodb.vw_trend_batch to halo with grant option;

grant select on halodb.vw_trend_batch to interface_datamart with grant option;

grant update on halodb.vw_trend_batch to halo;


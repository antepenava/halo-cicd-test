-- liquibase formatted sql
-- changeset HALODB:1764246590562 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_history.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_history.sql:null:08837d3f095e968391db6dd40e3e501b6401e171:create

grant delete on halodb.vw_meddra_history to halo;

grant insert on halodb.vw_meddra_history to halo;

grant select on halodb.vw_meddra_history to halo with grant option;

grant select on halodb.vw_meddra_history to interface_datamart with grant option;

grant update on halodb.vw_meddra_history to halo;


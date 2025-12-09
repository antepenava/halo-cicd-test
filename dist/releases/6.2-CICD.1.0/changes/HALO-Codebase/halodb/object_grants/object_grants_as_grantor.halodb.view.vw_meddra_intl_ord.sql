-- liquibase formatted sql
-- changeset HALODB:1764246590998 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_intl_ord.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_intl_ord.sql:null:e29dddc62a8f6d3987ad8bb0d6282e10f85663da:create

grant delete on halodb.vw_meddra_intl_ord to halo;

grant insert on halodb.vw_meddra_intl_ord to halo;

grant select on halodb.vw_meddra_intl_ord to halo with grant option;

grant select on halodb.vw_meddra_intl_ord to interface_datamart with grant option;

grant update on halodb.vw_meddra_intl_ord to halo;


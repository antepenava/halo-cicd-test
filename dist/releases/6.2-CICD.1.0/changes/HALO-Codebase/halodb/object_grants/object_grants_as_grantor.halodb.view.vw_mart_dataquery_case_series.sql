-- liquibase formatted sql
-- changeset HALODB:1764246589860 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mart_dataquery_case_series.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mart_dataquery_case_series.sql:null:dae8fb1f66fd87bb24de54340c7b81971503bd10:create

grant delete on halodb.vw_mart_dataquery_case_series to halo;

grant insert on halodb.vw_mart_dataquery_case_series to halo;

grant select on halodb.vw_mart_dataquery_case_series to halo with grant option;

grant select on halodb.vw_mart_dataquery_case_series to interface_datamart with grant option;

grant update on halodb.vw_mart_dataquery_case_series to halo;


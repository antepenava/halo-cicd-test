-- liquibase formatted sql
-- changeset HALODB:1764246571101 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.result_report_data.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.result_report_data.sql:null:fbcf37f7dcae45572cbe0ab7736f18a59ec6cbf4:create

grant delete on halodb.result_report_data to halo;

grant insert on halodb.result_report_data to halo;

grant select on halodb.result_report_data to halo;

grant update on halodb.result_report_data to halo;


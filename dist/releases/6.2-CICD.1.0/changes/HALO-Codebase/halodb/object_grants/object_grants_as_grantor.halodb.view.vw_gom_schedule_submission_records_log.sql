-- liquibase formatted sql
-- changeset HALODB:1764246583560 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_schedule_submission_records_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_schedule_submission_records_log.sql:null:5693413cbc3a95742543aa741a6be38bd30c340a:create

grant delete on halodb.vw_gom_schedule_submission_records_log to halo;

grant insert on halodb.vw_gom_schedule_submission_records_log to halo;

grant select on halodb.vw_gom_schedule_submission_records_log to halo with grant option;

grant select on halodb.vw_gom_schedule_submission_records_log to interface_datamart with grant option;

grant update on halodb.vw_gom_schedule_submission_records_log to halo;


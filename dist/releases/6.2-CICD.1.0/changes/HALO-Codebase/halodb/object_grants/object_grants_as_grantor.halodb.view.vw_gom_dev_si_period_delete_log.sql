-- liquibase formatted sql
-- changeset HALODB:1764246575685 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_dev_si_period_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_dev_si_period_delete_log.sql:null:58fd4023e4597343971c106e43ffa2093503e95a:create

grant delete on halodb.vw_gom_dev_si_period_delete_log to halo;

grant insert on halodb.vw_gom_dev_si_period_delete_log to halo;

grant select on halodb.vw_gom_dev_si_period_delete_log to halo;

grant select on halodb.vw_gom_dev_si_period_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_dev_si_period_delete_log to halo;


-- liquibase formatted sql
-- changeset HALODB:1764246599738 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_report_signal_master_list.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_report_signal_master_list.sql:null:1f49bfae56413b441bf95d2442092ea2ebc46ac4:create

grant delete on halodb.vw_report_signal_master_list to halo;

grant insert on halodb.vw_report_signal_master_list to halo;

grant select on halodb.vw_report_signal_master_list to halo with grant option;

grant select on halodb.vw_report_signal_master_list to interface_datamart with grant option;

grant update on halodb.vw_report_signal_master_list to halo;


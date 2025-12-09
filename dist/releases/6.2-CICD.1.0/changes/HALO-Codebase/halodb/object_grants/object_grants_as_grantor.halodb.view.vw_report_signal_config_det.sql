-- liquibase formatted sql
-- changeset HALODB:1764246599706 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_report_signal_config_det.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_report_signal_config_det.sql:null:15eac4a594adbcd6e18146832968f009ec4bb9eb:create

grant delete on halodb.vw_report_signal_config_det to halo;

grant insert on halodb.vw_report_signal_config_det to halo;

grant select on halodb.vw_report_signal_config_det to halo with grant option;

grant select on halodb.vw_report_signal_config_det to interface_datamart with grant option;

grant update on halodb.vw_report_signal_config_det to halo;


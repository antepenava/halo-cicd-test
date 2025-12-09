-- liquibase formatted sql
-- changeset HALODB:1764246589106 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_device_risk_classification.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_device_risk_classification.sql:null:9193f3c7fb1db3c1cf76673dfb358ffdaa5a2daa:create

grant select on halodb.vw_lk_mpd_device_risk_classification to interface_datamart with grant option;


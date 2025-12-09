-- liquibase formatted sql
-- changeset HALO:1764246160869 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.view.vw_lk_mpd_device_risk_classification.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.view.vw_lk_mpd_device_risk_classification.sql:null:3fda5ea3b93b68ddd014bea2c0ec30fae2ce3189:create

grant select on halo.vw_lk_mpd_device_risk_classification to interface_datamart with grant option;


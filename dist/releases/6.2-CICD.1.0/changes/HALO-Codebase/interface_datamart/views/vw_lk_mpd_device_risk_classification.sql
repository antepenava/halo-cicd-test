-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329976158 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_device_risk_classification.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_device_risk_classification.sql:null:cc239662417b6e9e0b4023c02385e742b3759d9f:create

create or replace force editionable view interface_datamart.vw_lk_mpd_device_risk_classification (
    pk,
    code,
    description,
    last_modified_date
) as
    select
        src.pk,
        src.code,
        src.description,
        src.last_modified_date
    from
        halodb.vw_lk_mpd_device_risk_classification src;


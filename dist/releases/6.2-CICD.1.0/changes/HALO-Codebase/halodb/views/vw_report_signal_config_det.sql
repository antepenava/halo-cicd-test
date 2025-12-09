-- liquibase formatted sql
-- changeset HALODB:1764329939075 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_report_signal_config_det.sql
-- sqlcl_snapshot src/database/halodb/views/vw_report_signal_config_det.sql:null:4fb55d3d7b109f8ed6a7e08dc2d72b26ed1de87c:create

create or replace force editionable view halodb.vw_report_signal_config_det (
    parameter,
    value,
    entity_id
) as
    select
        parameter,
        value,
        entity_id
    from
        halodb.report_signal_config_det src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


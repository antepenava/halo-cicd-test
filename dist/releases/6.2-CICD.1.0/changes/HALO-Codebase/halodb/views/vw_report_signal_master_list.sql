-- liquibase formatted sql
-- changeset HALODB:1764329939134 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_report_signal_master_list.sql
-- sqlcl_snapshot src/database/halodb/views/vw_report_signal_master_list.sql:null:203af226141af6cba730b3adf750d090b92b0a05:create

create or replace force editionable view halodb.vw_report_signal_master_list (
    master_id,
    revision,
    entity_id
) as
    select
        master_id,
        revision,
        entity_id
    from
        halodb.report_signal_master_list src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- liquibase formatted sql
-- changeset HALODB:1764329915602 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_idap_substance_group_report_hitlist.sql
-- sqlcl_snapshot src/database/halodb/views/vw_idap_substance_group_report_hitlist.sql:null:eaf1d3a4e5d816086f80b8741a966c927aa97019:create

create or replace force editionable view halodb.vw_idap_substance_group_report_hitlist (
    adr,
    master_id,
    revision,
    nsf
) as
    select
        adr,
        master_id,
        revision,
        nsf
    from
        halodb.idap_substance_group_report_hitlist src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


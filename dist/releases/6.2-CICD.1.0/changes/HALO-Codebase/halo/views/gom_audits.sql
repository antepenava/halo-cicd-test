-- liquibase formatted sql
-- changeset HALO:1764329009926 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_audits.sql
-- sqlcl_snapshot src/database/halo/views/gom_audits.sql:null:2e64b1be9772fc07369c6ab3dd37955c484e9ad8:create

create or replace force editionable view halo.gom_audits (
    capa,
    current_revision,
    audit_id,
    revision,
    finding,
    finding_date,
    finding_id,
    gom_grading,
    other_no,
    page_id,
    resolution_date
) as
    select
        child_char4000_2,
        child_current_revision,
        child_id,
        child_revision,
        child_char4000_1,
        child_char255_2,
        child_char255_3,
        child_char255_4,
        child_char255_1,
        page_id,
        child_char255_5
    from
        gom_process_child
    where
        page_id = 42
with check option;


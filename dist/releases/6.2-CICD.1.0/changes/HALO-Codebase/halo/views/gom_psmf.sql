-- liquibase formatted sql
-- changeset HALO:1764329021147 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_psmf.sql
-- sqlcl_snapshot src/database/halo/views/gom_psmf.sql:null:baa2bb3af2e707558b30d1ff6f6c7e258f2fac28:create

create or replace force editionable view halo.gom_psmf (
    audit_log_notes,
    current_revision,
    psmf_id,
    revision,
    header_1,
    header_2,
    header_3,
    header_4,
    header_5,
    note_1,
    note_2,
    note_3,
    note_4,
    note_5,
    page_id,
    psmf_date
) as
    select
        child_char4000_6,
        child_current_revision,
        child_id,
        child_revision,
        child_char255_1,
        child_char255_2,
        child_char255_3,
        child_char255_4,
        child_char255_5,
        child_char4000_1,
        child_char4000_2,
        child_char4000_3,
        child_char4000_4,
        child_char4000_5,
        page_id,
        child_date_1
    from
        gom_process_child
    where
        page_id = 50
with check option;


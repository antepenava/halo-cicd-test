-- liquibase formatted sql
-- changeset HALO:1764329012401 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_icsrs.sql
-- sqlcl_snapshot src/database/halo/views/gom_icsrs.sql:null:444f76f256c857c8e744b8f6ee0212f7115cd374:create

create or replace force editionable view halo.gom_icsrs (
    current_revision,
    icsr_id,
    revision,
    icsr_awaredate,
    icsr_casecausality,
    icsr_caseseriousness,
    icsr_concomitantmedication,
    icsr_medicalhistory,
    icsr_narrative,
    icsr_occurcountry,
    icsr_patientinformation,
    icsr_reporterinformation,
    icsr_wwui,
    page_id,
    sdb_icsr_id,
    icsr_notes,
    study_id
) as
    select
        child_current_revision,
        child_id,
        child_revision,
        child_date_1,
        child_num_2,
        child_num_3,
        child_char4000_1,
        child_char4000_2,
        child_clob,
        child_num_1,
        child_char4000_3,
        child_char4000_4,
        child_char255_1,
        page_id,
        child_char255_2,
        child_clob_1,
        master_study_id
    from
             gom_process_child
        join gom_process_master on master_id = child_id
                                   and revision = child_revision
                                   and nvl(master_deactivated, 0) = 0
    where
        page_id = 14
with check option;


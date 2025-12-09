-- liquibase formatted sql
-- changeset HALO:1764329010003 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_capa.sql
-- sqlcl_snapshot src/database/halo/views/gom_capa.sql:null:7a0f641e2cd5498a2db30c53dba8d90a7a37a39a:create

create or replace force editionable view halo.gom_capa (
    action_completion_date,
    action_initial_date,
    capa_actiondescription,
    capa_ca_flag,
    capa_pa_flag,
    capa_rootcause,
    capa_status,
    current_revision,
    capa_id,
    revision,
    capa_issuetype,
    page_id,
    capa_severity
) as
    select
        child_date_2,
        child_date_1,
        child_char4000_2,
        child_num_3,
        child_num_2,
        child_char4000_1,
        child_num_1,
        child_current_revision,
        child_id,
        child_revision,
        child_num_5,
        page_id,
        child_num_6
    from
        gom_process_child
    where
        page_id = 43
with check option;


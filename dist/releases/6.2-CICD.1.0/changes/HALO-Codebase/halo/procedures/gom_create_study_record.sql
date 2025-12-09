-- liquibase formatted sql
-- changeset HALO:1764246468388 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_create_study_record.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_create_study_record.sql:null:7026d7f2e28bb1250f8bd4623a5d1b6f907ae375:create

create or replace procedure halo.gom_create_study_record (
    p_gom_study_id       number default null,
    p_master_id          number default null,
    p_revision           number default null,
    p_status             varchar2 default null,
    p_phase              varchar2 default null,
    p_start_date         date default null,
    p_end_planned_date   date default null,
    p_end_date           date default null,
    p_sponsor_name       varchar2 default null,
    p_territory_notes    varchar2 default null,
    p_objectives         varchar2 default null,
    p_keywords           varchar2 default null,
    p_focus              varchar2 default null,
    p_enrolment          varchar2 default null,
    p_protocol_num       varchar2 default null,
    p_protocol_title     varchar2 default null,
    p_project_id         varchar2 default null,
    p_trial_identifier   varchar2 default null,
    p_api                varchar2 default null,
    p_api_notes          varchar2 default null,
    p_drug_identifier    varchar2 default null,
    p_pass               varchar2 default null,
    p_pass_eu            varchar2 default null,
    p_paes               varchar2 default null,
    p_blinding_type      number default null,
    p_blinding_status    number default null,
    p_study_type_id      varchar2 default null,
    p_other_study_type   varchar2 default null,
    p_last_modified_date timestamp default null
) is 
------------------------------------------------ 
-- Purpose:            Creates a study record
-- Input/Output:       N/A 
-- Version:            1.0 
-- Changes:            1.0 2024-12-12, Created (DH) 
------------------------------------------------  

    unique_record_id number := p_gom_study_id;
    record_revision  number;
begin
    record_revision := nvl(p_revision,
                           gom_current_prec_revision(p_master_id));
    if unique_record_id is null then
        unique_record_id := halo.seq_gom_study_pk.nextval;
    end if;
    insert into gom_study (
        gom_study_id,
        master_id,
        revision,
        status,
        phase,
        start_date,
        end_planned_date,
        end_date,
        sponsor_name,
        territory_notes,
        objectives,
        keywords,
        focus,
        enrolment,
        protocol_num,
        protocol_title,
        project_id,
        trial_identifier,
        api,
        api_notes,
        drug_identifier,
        pass,
        pass_eu,
        paes,
        blinding_type,
        blinding_status,
        study_type_id,
        other_study_type,
        last_modified_date
    ) values ( unique_record_id,
               p_master_id,
               record_revision,
               p_status,
               p_phase,
               p_start_date,
               p_end_planned_date,
               p_end_date,
               p_sponsor_name,
               p_territory_notes,
               p_objectives,
               p_keywords,
               p_focus,
               p_enrolment,
               p_protocol_num,
               p_protocol_title,
               p_project_id,
               p_trial_identifier,
               p_api,
               p_api_notes,
               p_drug_identifier,
               p_pass,
               p_pass_eu,
               p_paes,
               p_blinding_type,
               p_blinding_status,
               p_study_type_id,
               p_other_study_type,
               p_last_modified_date );

exception
    when others then
        halo_db_logger.write_log('ICSR',
                                 'HALO',
                                 'GOM_CREATE_STUDY_RECORD',
                                 'Error in procedure GOM_CREATE_STUDY_RECORD',
                                 4,
                                 'Case ID: '
                                 || p_master_id
                                 || ' Exception: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());
end;
/


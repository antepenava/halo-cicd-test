-- liquibase formatted sql
-- changeset HALO:1764246466785 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_create_icsr_from_literature.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_create_icsr_from_literature.sql:null:4d8af456d84b228c8532d00ba56f0bd6e649bd7f:create

create or replace procedure halo.gom_create_icsr_from_literature (
    p_wf_task_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            Creates an ICSR case from a literature article
-- Input/Output:       p_wf_task_instance_id: ID of the task instance configured for translation 
-- Version:            1.0, 2023-01-11
-- Changes:            1.0, Created (PSP) 
--                     1.1, 2024-11-14: Amit: Create ICSR data json fix (added returning clob)
------------------------------------------------  
    l_master_id        number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision         number := gom_current_prec_revision(l_master_id);
    l_create_icsr      number;
    l_icsr_workflow    number := gom_get_common_profile_value('Literature review', 'Literature article ICSR intake workflow ID');
    l_icsr_master_type number := 0;
    l_master_id_icsr   number;
    l_link_type        number := 4;  /* "Linked record type" */
    l_master_title     varchar2(500);
    l_reference        varchar2(4000);
    l_publishdatechar  varchar2(10);
    l_publishdate      date;
    l_icsrcontent      clob;
    l_master_id_dummy  number;
    l_clobdummy1       clob;
    l_clobdummy2       clob;
    l_abstract         varchar2(4000 char);
begin
    begin
        -- Get article review form attributes
        select
            nvl(child_char255_14, 0),
            m.master_title,
            child_char255_2
            || ', '
            || child_char255_3,
            child_date_1,
            child_char4000_1
        into
            l_create_icsr,
            l_master_title,
            l_reference,
            l_publishdate,
            l_abstract
        from
                 gom_process_master m
            join gom_process_child c on c.child_id = m.master_id
                                        and c.child_revision = m.revision
                                        and m.master_id = l_master_id
                                        and m.current_revision = 1;

        begin
            select
                to_char(l_publishdate, 'YYYY')
            into l_publishdatechar
            from
                dual;

            l_reference := l_reference
                           || ' '
                           || l_publishdatechar;
        exception
            when others then
                l_publishdatechar := 'Unknown publish date';
        end;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Literature form not found',
                p_pending_jobs => 0
            );

            return;
    end;

    if l_create_icsr = 1 then
        select
            lv_numval1
        into l_icsr_master_type
        from
            gom_lv
        where
                lv_refid = 10
            and lv_numval2 = l_icsr_workflow
            and lv_charval1 = 'Literature';

        gom_create_new_record(
            p_wf_coreprocess => 1,
            p_study_id       => null,
            p_title          => substr('ICSR from article: ' || l_master_title, 1, 255),
            p_wf_id          => l_icsr_workflow,
            p_description    => null,
            p_type           => l_icsr_master_type,
            p_comments       => 'Created automatically from literature article',
            p_new_record     => l_master_id_icsr,
            p_schedule       => 1
        );

        if l_master_id_icsr is not null then
            -- Copy attachments
            gom_copy_s3_files_to_record(
                p_master_id        => l_master_id,
                p_target_master_id => l_master_id_icsr
            ); 
            -- Update literature attributes on attachment
            update gom_attachment
            set
                comments = 1 -- LITERATURE
            -- Title of the file remains same 
            --TITLE = substr(l_reference, 1, 500)
            where
                    master_id = l_master_id_icsr
                and revision = 1;
            -- Link records
            master.link_record(
                p_master_id        => l_master_id,
                p_revision         => gom_current_prec_revision(l_master_id),
                p_linked_master_id => l_master_id_icsr,
                p_link_type_id     => l_link_type,
                p_reason           => 'Literature review'
            );

        end if;

        -- Create ICSR data
        select
            json_object(
                'CASE_ID' value l_master_id_icsr,
                        'CASE_NUM' value l_master_id_icsr,
                        'VERSION_NO' value 0,
                        'WF_ACTIVITY_ID' value null,
                        'C_1_1' value '',
                        'C_1_2' value null,
                        'C_1_3' value 1,
                        'C_1_4' value to_char(current_date, 'YYYYMMDD'),
                        'C_1_5' value to_char(current_date, 'YYYYMMDD'),
                        'REPORTER_INFO_C_2_R' value json_array(
                    json_object(
                        'CASE_ID' value l_master_id_icsr,
                        'SEQ_NUM' value 1,
                        'C_2_R_1_1' value '',
                        'C_2_R_1_2' value '',
                        'C_2_R_1_3' value ''
                    returning clob)
                returning clob),
                        'PATIENT_D' value json_array(
                    json_object(
                        'CASE_ID' value l_master_id_icsr,
                        'D_2_1' value null
                    returning clob)
                returning clob),
                        'EVENTS_E' value(
                    select
                        json_arrayagg(
                            json_object(
                                'CASE_ID' value l_master_id_icsr,
                                'EVENT_SEQ_NUM' value rownum,
                                'E_I_1_2' value keyword
                            returning clob)
                        returning clob)
                    from
                        (
                            select distinct
                                keyword
                            from
                                gom_process_master_x_keywords
                            where
                                    master_id = l_master_id
                                and context = 'DX_NAME'
                        )
                )
            format json,
                        'NARRATIVES_H' value json_array(
                    json_object(
                        'CASE_ID' value l_master_id_icsr,
                        'H_1' value l_abstract,
                        'H_2' value null,
                        'H_4' value null
                    returning clob)
                returning clob),
                        'PRODUCT_G_K' value(
                    select
                        json_arrayagg(
                            json_object(
                                'CASE_ID' value l_master_id_icsr,
                                'PRODUCT_SEQ_NUM' value rownum,
                                'G_K_1' value 1,
                                'PRODUCT_TYPE' value 1,
                                'G_K_2_2' value keyword
                            returning clob)
                        returning clob)
                    from
                        (
                            select distinct
                                keyword
                            from
                                gom_process_master_x_keywords
                            where
                                    master_id = l_master_id
                                and context = 'GENERIC_NAME'
                        )
                )
            format json returning clob)
        into l_icsrcontent
        from
            dual;

        icsr_import_xml.gom_e2br3_icsr_data_insert(
            p_json_text               => l_icsrcontent,
            p_master_id               => l_master_id_icsr,
            p_revision                => 1,
            p_dml_type                => 'UPDATE',
            p_new_master_id           => l_master_id_dummy,
            p_presigned_url_list      => l_clobdummy1,
            p_presigned_filename_list => l_clobdummy2,
            p_wf_task_id              => null
        );

        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 0,
            p_notes        => 'ICSR created',
            p_pending_jobs => 0
        );

    else
        -- Update the workflow history
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 0,
            p_notes        => 'ICSR creation is not relevant - skipping..',
            p_pending_jobs => 0
        );
    end if;

    -- Complete workflow step
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Failed to create case ('
                       || sqlerrm
                       || ')',
            p_pending_jobs => 0
        );
end;
/


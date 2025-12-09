-- liquibase formatted sql
-- changeset HALO:1764324935294 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_hv_generate_asr_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_hv_generate_asr_bot.sql:null:faab3adca3ce703d3f5145125ff40349fba76427:create

create or replace procedure halo.gom_hv_generate_asr_bot (
    p_wf_task_instance_id in number
) is 
/* 
------------------------------------------------  
Purpose: This automation generates the annual summary report and attaches it to the current records
Input/Output:      p_wf_task_instance_id: Task instance to complete
-- Changes:        1.0 2024-04-24 JD: Created CUST-258
--                 2.0 2025-07-08 JD HLP-13780 MHRA Bloods Backport 
------------------------------------------------  
*/
    v_master_id                number := gom_get_instance_master_id(p_wf_task_instance_id);
    v_revision                 number := gom_current_prec_revision(gom_get_instance_master_id(p_wf_task_instance_id));
    l_sae_wf_id                number := gom_get_common_profile_value('Haemovigilance', 'SAE Workflow ID');
    l_sar_wf_id                number := gom_get_common_profile_value('Haemovigilance', 'SAR Workflow ID');
    v_master_wf_id             number;
    v_master_orgentity_dest_id number;
    v_master_parent_id         number;
    v_period_start             date;
    v_period_end               date;
    v_count_sae                number;
    v_count_sar                number;
    v_is_be                    number;
    v_nil_let_tmpl_id          number := gom_get_common_profile_value('Haemovigilance', 'NIL Letter Template ID');
    v_asr_let_tmpl_id          number := gom_get_common_profile_value('Haemovigilance', 'ASR Letter Template ID');
    v_asr_be_let_tmpl_id       number := gom_get_common_profile_value('Haemovigilance', 'ASR BE Letter Template ID');
    v_asr_rpt_tmpl_id          number := gom_get_common_profile_value('Haemovigilance', 'ASR Report Template ID');
    v_master_type_id           number;
begin 

	--get scheduler record (parent) and target HV organization
    select
        gm.master_parent_id,
        gm.master_orgentity_dest_id,
        gm.master_wf_id,
        case
            when substr(go.comment_org,
                        instr(go.comment_org, 'NBS Region: ') + 12) = 'Blood Establishment' then
                1
            else
                0
        end is_be
    into
        v_master_parent_id,
        v_master_orgentity_dest_id,
        v_master_wf_id,
        v_is_be
    from
        gom_process_master gm,
        gom_process_master go_m,
        gom_orgentities    go
    where
            gm.master_id = v_master_id
        and gm.revision = v_revision
        and go_m.master_id = gm.master_orgentity_dest_id
        and go.orgentities_id = go_m.master_id
        and go.revision = go_m.revision
        and go_m.current_revision = 1;

	--get period start date and end date
    begin
        select
            gc.child_date_1,
            gc.child_date_2
        into
            v_period_start,
            v_period_end
        from
            gom_process_master gm,
            gom_process_child  gc
        where
                gm.master_id = gc.child_id
            and gm.revision = gc.child_revision
            and gc.page_id = 5042
            and gm.master_id = v_master_parent_id
            and gm.current_revision = 1;

    exception
        when others then
            v_period_start := null;
            v_period_end := null;
    end;

	--default to last year if start or end is not populated
    if v_period_start is null
       or v_period_end is null then
        select
            trunc(trunc(sysdate, 'YYYY') - 1,
                  'YYYY'),
            trunc(sysdate, 'YYYY') - 1
        into
            v_period_start,
            v_period_end
        from
            dual;

    end if;

	--count sae records for the selected HV organization that have been confirmed in the reporting period
    select
        count(*)
    into v_count_sae
    from
        gom_process_master gm,
        gom_process_child  gc
    where
            gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0
        and gm.master_wf_id = l_sae_wf_id
        and gc.child_id = gm.master_id
        and gc.child_revision = gm.revision
        and gc.page_id = 5040 --HV SAE Details
        and gc.child_num_2 = v_master_orgentity_dest_id --Reporting Organisation
        and nvl(gc.child_num_7, 0) = 0 --Exclude Report from Statistics
        and gc.child_date_2 >= v_period_start --Confirmation Date
        and gc.child_date_2 <= v_period_end; --Confirmation Date

	--count sar records for the selected HV organization that have been confirmed in the reporting period
    select
        count(*)
    into v_count_sar
    from
        gom_process_master gm,
        gom_process_child  gc
    where
            gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0
        and gm.master_wf_id = l_sar_wf_id
        and gc.child_id = gm.master_id
        and gc.child_revision = gm.revision
        and gc.page_id = 5041 --HV SAR Details
        and gc.child_num_2 = v_master_orgentity_dest_id --Reporting Organisation
        and nvl(gc.child_num_7, 0) = 0 --Exclude Report from Statistics
        and gc.child_date_2 >= v_period_start --Confirmation Date
        and gc.child_date_2 <= v_period_end; --Confirmation Date


	--no incident confirmed in reporting period -> generate nil letter
    if
        v_count_sae = 0
        and v_count_sar = 0
    then
        begin
            select
                type_id
            into v_master_type_id
            from
                view_master_types
            where
                    wf_id = v_master_wf_id
                and type = 'Nil return letter';

        exception
            when others then
                v_master_type_id := null;
        end;

        begin
            gom_print_template(
                p_process_record_id       => v_master_id,
                p_process_record_revision => v_revision,
                p_template_id             => v_nil_let_tmpl_id,
                p_is_letter               => 1
            );

        end;

        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 0,
            p_notes        => 'No incident confirmed in reporting period. Nil letter generated.',
            p_pending_jobs => 0
        );

    else --incident(s) confirmed in reporting period -> generate ASR letter and ASR report

        if v_is_be = 1 then
            begin
                select
                    type_id
                into v_master_type_id
                from
                    view_master_types
                where
                        wf_id = v_master_wf_id
                    and type = 'Blood Establishment letter';

            exception
                when others then
                    v_master_type_id := null;
            end;

            begin
                gom_print_template(
                    p_process_record_id       => v_master_id,
                    p_process_record_revision => v_revision,
                    p_template_id             => v_asr_be_let_tmpl_id,
                    p_is_letter               => 1
                );

            end;

			--ASR report
            begin
                gom_print_template(
                    p_process_record_id       => v_master_id,
                    p_process_record_revision => v_revision,
                    p_template_id             => v_asr_rpt_tmpl_id,
                    p_format                  => 'application/pdf',
                    p_filename                => 'AnnualSummaryReport'
                );
            end;

            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 0,
                p_notes        => 'Incident(s) confirmed in reporting period. Blood establishment letter and report generated.',
                p_pending_jobs => 0
            );

        else
            begin
                select
                    type_id
                into v_master_type_id
                from
                    view_master_types
                where
                        wf_id = v_master_wf_id
                    and type = 'Hospital letter';

            exception
                when others then
                    v_master_type_id := null;
            end;

			--ASR letter
            begin
                gom_print_template(
                    p_process_record_id       => v_master_id,
                    p_process_record_revision => v_revision,
                    p_template_id             => v_asr_let_tmpl_id,
                    p_is_letter               => 1
                );

            end;

			--ASR report
            begin
                gom_print_template(
                    p_process_record_id       => v_master_id,
                    p_process_record_revision => v_revision,
                    p_template_id             => v_asr_rpt_tmpl_id,
                    p_format                  => 'application/pdf',
                    p_filename                => 'AnnualSummaryReport'
                );
            end;

            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 0,
                p_notes        => 'Incident(s) confirmed in reporting period. ASR letter and report generated.',
                p_pending_jobs => 0
            );

        end if;
    end if;

    update gom_process_master
    set
        master_type = v_master_type_id
    where
            master_id = v_master_id
        and revision = v_revision;

	-- Complete workflow step
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'ASR report generation failed for unexpected reasons'
                       || utl_http.get_detailed_sqlerrm
                       || sqlerrm,
            p_pending_jobs => 0
        );
end gom_hv_generate_asr_bot;
/


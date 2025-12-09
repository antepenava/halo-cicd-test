-- liquibase formatted sql
-- changeset HALO:1764324921475 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_dataquery_generate_signal_alerts.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_dataquery_generate_signal_alerts.sql:null:ce3b0d0c5d8e684e55bf81f425d447bc66c4d25a:create

create or replace procedure halo.gom_dataquery_generate_signal_alerts (
    p_wf_task_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            Generate signal alert records based on alert configuration table (Page 272, threshold and suppression setup)
-- Input/Output:       p_wf_task_instance_id: ID of the task instance configured for translation 
-- Version:            1.0, 2023-01-11
-- Changes:            1.0, Created (https://insife.atlassian.net/browse/HLP-3342) 
--                     2.0, 2023-05-27 PSP, changed the count check to >= (larger than or equal to) 
--                     3.0, 2024_07_02 psp, Added support for child form (page 289) 
--                     4.0, 2023-08-06 PSP, Added "source" - from HALODEMO POC 
--                     5.0, 2023-08-27 PSP, added cumulative limits 
--                     6.0, 2023-07-06 PSP, Updated child fields - aligned with updates to page 272, HLP-9479 
--                     7.0, 2024-08-16 HLP-10128 PSP, Updated count threshold to >= instead of > 
--                     8.0, 2024-08-26, HLP-10199 PSP, Updated to update alert notes with details. Added substr. to 255 for product name field. Corrected mapping error for child_num_14 --> 10
------------------------------------------------  
    l_master_id          number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision           number := gom_current_prec_revision(l_master_id);
    l_signalalertwf_id   number := gom_get_common_profile_value('Signal alerts', 'Signal alert workflow');
    l_signalalerttype_id number := gom_get_common_profile_value('Signal alerts', 'Signal alert type ID');
    l_supressuntil       date;
    l_suppresswhenlinked number;
    l_prr_th             number;
    l_ror_th             number;
    l_prr_cum_th         number;
    l_ror_cum_th         number;
    l_chi_th             number;
    l_eb5_th             number;
    l_alertmaster_id     number;
    l_alertdescription   varchar2(4000);
    l_existingalert      number;
    l_coreprocess        number;
    l_organization       number;
    l_title              gom_process_master.master_title%type;
    l_counter            number := 0;
    l_countersuppressed  number := 0;
    l_count              number;
    l_description        varchar2(4000 char) := 'Auto-created';
begin 
    -- Get alert configurations 
    if l_signalalertwf_id is null then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Signal alert workflow is not configured - skipping..',
            p_pending_jobs => 0
        );

        gom_complete_wf_step(p_wf_task_instance_id, current_date);
        return;
    end if;

    if
        l_signalalertwf_id is not null
        and l_master_id is not null
    then
        begin
            select
                wf_coreprocess
            into l_coreprocess
            from
                gom_wf
            where
                wf_id = l_signalalertwf_id;

            select
                master_orgentity_id,
                master_title
            into
                l_organization,
                l_title
            from
                gom_process_master
            where
                    master_id = l_master_id
                and revision = l_revision;

            select
                child_date_1,
                child_num_5,
                child_num_10,
                child_num_11,
                child_num_12,
                child_num_13,
                nvl(child_num_16, 0),
                child_num_14,
                child_num_15
            into
                l_supressuntil,
                l_suppresswhenlinked,
                l_prr_th,
                l_ror_th,
                l_chi_th,
                l_eb5_th,
                l_count,
                l_prr_cum_th,
                l_ror_cum_th
            from
                gom_process_child
            where
                    child_id = l_master_id
                and child_revision = l_revision
                and page_id = 272; -- Alert config.
        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Signal alert configurations not found',
                    p_pending_jobs => 0
                );

                gom_complete_wf_step(p_wf_task_instance_id, current_date);
                return;
        end;

    end if;
    -- Get number of suppressed cases by date
    select
        count(1)
    into l_countersuppressed
    from
        mart_dataquery_dec_drug_frequencies
    where
            run_master_id = l_master_id
        and run_revision = l_revision
        and ( ror is null
              or l_ror_th is null
              or ror >= l_ror_th )
        and ( prr is null
              or l_prr_th is null
              or prr >= l_prr_th )
        and ( ror_cumulative is null
              or l_ror_cum_th is null
              or ror_cumulative >= l_ror_cum_th )
        and ( prr_cumulative is null
              or l_prr_cum_th is null
              or prr_cumulative >= l_prr_cum_th )
        and ( eb05 is null
              or l_eb5_th is null
              or eb05 >= l_eb5_th )
        and ( ch_sq is null
              or l_chi_th is null
              or ch_sq >= l_chi_th )
        and ( l_supressuntil is not null
              and l_supressuntil >= current_date )
        and ( l_ror_th is not null
              or l_prr_th is not null
              or l_eb5_th is not null
              or l_chi_th is not null )
        and ( l_count <= nvl(dec_count, 0) );
    -- Create alerts
    for r in (
        select
            *
        from
            (
                select
                    id,
                    ror,
                    prr,
                    ror_cumulative,
                    prr_cumulative,
                    eb05,
                    ch_sq,
                    ch_sq_cumulative,
                    ' ('
                    || signal_product_name
                    || ', '
                    || event_pt
                    || ')' alertdescription,
                    run_master_id,
                    run_revision,
                    signal_product_name,
                    event_pt,
                    case
                        when ( ror is null
                               or l_ror_th is null
                               or ror >= l_ror_th ) then
                            1
                        else
                            0
                    end    ror_th,
                    case
                        when ( prr is null
                               or l_prr_th is null
                               or prr >= l_prr_th ) then
                            1
                        else
                            0
                    end    prr_th,
                    case
                        when ( ror_cumulative is null
                               or l_ror_cum_th is null
                               or ror_cumulative >= l_ror_cum_th ) then
                            1
                        else
                            0
                    end    ror_cum_th,
                    case
                        when ( prr_cumulative is null
                               or l_prr_cum_th is null
                               or prr_cumulative >= l_prr_cum_th ) then
                            1
                        else
                            0
                    end    prr_cum_th,
                    case
                        when ( eb05 is null
                               or l_eb5_th is null
                               or eb05 >= l_eb5_th ) then
                            1
                        else
                            0
                    end    eb05_th,
                    case
                        when ( ch_sq is null
                               or l_chi_th is null
                               or ch_sq >= l_chi_th ) then
                            1
                        else
                            0
                    end    chi_th
                from
                    mart_dataquery_dec_drug_frequencies
                where
                        run_master_id = l_master_id
                    and run_revision = l_revision
																		
																		
																									  
																									  
																		  
																			
																			 
												  
                -- At least one threshold must be set
                    and ( l_prr_cum_th is not null
                          or l_ror_cum_th is not null
                          or l_ror_th is not null
                          or l_prr_th is not null
                          or l_eb5_th is not null
                          or l_chi_th is not null )
                    and ( l_supressuntil is null
                          or l_supressuntil < current_date )
                    and ( l_count <= nvl(dec_count, 0) )
            )
        where
            ror_th = 1
            or prr_th = 1
            or ror_cum_th = 1
            or prr_cum_th = 1
            or eb05_th = 1
            or chi_th = 1
    ) loop

            -- Create signal

        begin
            begin
                select
                    alert_id
                into l_existingalert
                from
                    mart_dataquery_dec_drug_frequencies
                where
                        run_master_id = l_master_id
                    and run_revision = l_revision
                    and alert_id is not null
                    and signal_product_name = r.signal_product_name
                    and event_pt = r.event_pt
                    and rownum = 1; /* Not needed, but added for robustness */
            exception
                when others then
                    l_existingalert := null;
            end;

            if
                l_existingalert is not null
                and l_suppresswhenlinked = 1
            then
                l_countersuppressed := l_countersuppressed + 1;
            else
                gom_create_new_record(
                    p_wf_coreprocess => l_coreprocess,
                    p_orgentity_id   => l_organization,
                    p_title          => substr(l_title || r.alertdescription, 1, 255),
                    p_wf_id          => l_signalalertwf_id,
                    p_type           => l_signalalerttype_id,
                    p_comments       => 'Created by alert automation. ' || r.alertdescription,
                    p_new_record     => l_alertmaster_id
                );

                gom_create_child_record(
                    p_child_id         => l_alertmaster_id,
                    p_child_num_1      => r.run_master_id,
                    p_child_num_2      => r.run_revision,
                    p_child_char255_1  => substr(r.signal_product_name, 1, 255),
                    p_child_char255_2  => r.event_pt,
                    p_child_char255_3  => r.ror,
                    p_child_char255_4  => r.prr,
                    p_page_id          => 289,
                    p_child_num_8      => r.ror_cumulative,
                    p_child_num_9      => r.prr_cumulative,
                    p_child_char255_6  => r.ch_sq,
                    p_child_num_10     => r.ch_sq_cumulative,
                    p_child_char4000_1 => l_description
                                          || '. Triggered by: '
                                          ||
                                          case
                                              when r.ror_th = 1
                                                   and l_ror_th is not null
                                                   and r.ror is not null then
                                                  'ROR. '
                                          end
                                          ||
                                          case
                                              when r.prr_th = 1
                                                   and l_prr_th is not null
                                                   and r.prr is not null then
                                                  'PRR. '
                                          end
                                          ||
                                          case
                                              when r.ror_cum_th = 1
                                                   and l_ror_cum_th is not null
                                                   and r.ror_cumulative is not null then
                                                  'ROR Cum. '
                                          end
                                          ||
                                          case
                                              when r.prr_cum_th = 1
                                                   and l_prr_cum_th is not null
                                                   and r.prr_cumulative is not null then
                                                  'PRR Cum. '
                                          end
                );

                master.link_record(
                    p_master_id        => l_master_id,
                    p_revision         => l_revision,
                    p_linked_master_id => l_alertmaster_id,
                    p_link_type_id     => 4,
                    p_reason           => 'Automated signal'
                );

                update mart_dataquery_dec_drug_frequencies -- This overwrites ID for alerts that might already be created for the same product/event
                set
                    alert_id = l_alertmaster_id
                where
                        run_master_id = l_master_id
                    and run_revision = l_revision
                    and id = r.id;

                l_counter := l_counter + 1;
            end if;

        end;
    end loop;

    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'Signal alerts created: '
                   || l_counter
                   || '. Suppressed: '
                   || l_countersuppressed,
        p_pending_jobs => 0
    );  
    -- Complete workflow step
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Failed to create signal alert ('
                       || sqlerrm
                       || ')',
            p_pending_jobs => 0
        );
end;
/


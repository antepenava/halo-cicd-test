-- liquibase formatted sql
-- changeset HALO:1764246474475 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_dataquery_populate_mart_run.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_dataquery_populate_mart_run.sql:null:50cd727b6c9c75ead588efebc672bb432cea666d:create

create or replace procedure halo.gom_dataquery_populate_mart_run (
    p_wf_task_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            This procedure populates the data query aggregations in MART_DATAQUERY_RUN
-- Input/Output:       p_wf_task_instance_id: ID of the task instance configured for translation 
-- Version:            1.0, 2023-01-11
-- Changes:            1.0, Created (PSP) https://insife.atlassian.net/browse/HLP-3342
--                     2.0, PSP, 2023-08-25, HLP-6217 minor bug fixes to counts and aggregations
  --                   3.0, PSP, 2023-10-21, Re-factored slice logic, added Scheduler logic to work with the month def. on the periodicy code list (HLP-6713) 
  --                   4.0, psp, 2024-01-16, Added quantity to support sales data 
  --                   5.0, PSP, 2024-08-08, Updated page 143 to page 182. 
  --                   6.0, PSP, 2024-08-12, HLP-10047, Updated to support config. from other records
  
------------------------------------------------  
    l_master_id            number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision             number := gom_current_prec_revision(l_master_id);
    l_periodicity_days     number;
    l_periodicity_months   number;
    l_start                date;
    l_end                  date;
    l_slice_start          date;
    l_slice_end            date;
    l_slice_seq_no         number;
    l_linkedconfigid       number;
    l_linkedconfigrevision number;
begin 
    -- Get core date configurations

    begin
        select
            child_num_25,
            gom_current_prec_revision(child_num_25)
        into
            l_linkedconfigid,
            l_linkedconfigrevision
        from
            gom_process_child
        where
                child_id = l_master_id
            and child_revision = l_revision;

    exception
        when others then
            l_linkedconfigid := null;
            l_linkedconfigrevision := null;
    end;

    begin
        select
            nvl((
                select
                    lv_numval2
                from
                    gom_lv
                where
                        lv_refid = 81
                    and lv_numval1 = child_num_10
            ), 0), -- periodicity in days 
            nvl((
                select
                    lv_numval3
                from
                    gom_lv
                where
                        lv_refid = 81
                    and lv_numval1 = child_num_10
            ), 0), -- periodicity in months
            child_date_1,
            child_date_2
        into
            l_periodicity_days,
            l_periodicity_months,
            l_start,
            l_end
        from
            gom_process_child
        where
                page_id = 182
            and child_id = nvl(l_linkedconfigid /* linked record filter */, l_master_id)
            and child_revision = nvl(l_linkedconfigrevision, l_revision);

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Please make sure to populate the query form',
                p_pending_jobs => 0
            );

            return;
    end;

    begin
        select
            max(nvl(data_slice_seq_no, 0)) + 1
        into l_slice_seq_no
        from
            mart_dataquery_run
        where
            run_master_id = l_master_id;

    exception
        when others then
            l_slice_seq_no := 1; -- First run
    end;

    if l_slice_seq_no is null then
        l_slice_seq_no := 1;
    end if;
    if l_start is null
       or l_end is null then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Please make sure to populate the query form start- and stop date fields',
            p_pending_jobs => 0
        );

        return;
    end if;
    -- Initialize slices
    l_slice_start := l_start;
    if l_periodicity_days + l_periodicity_months > 0 then
        l_slice_end := add_months(l_start, l_periodicity_months) + l_periodicity_days - 1;
    else
        l_slice_end := l_end;
    end if;
    -- Generate new case serie slices 
    while
        l_slice_start is not null
        and l_slice_end is not null
        and l_slice_start <= l_end
        and l_slice_seq_no is not null
    loop
        -- Make sure we cut of if the periodicity goes beyound the overall configured end-date
        if l_slice_end > l_end then
            l_slice_end := l_end;
        end if;
        -- Generate new case series
        insert into mart_dataquery_run (
            run_master_id,
            run_revision,
            run_date,
            run_completed_time,
            period,
            source,
            product_code,
            product_name,
            product_id,
            product_generic_name,
            atc_codes,
            gmdn_codes,
            active_ingredient,
            active_ingredient_id,
            prr,
            count_fatals,
            count_sadrs,
            count_adrs,
            count_phts,
            count_malfunctions,
            count_childcases,
            count_alertterms,
            count_imes,
            ror,
            data_slice_seq_no,
            data_slice_start,
            data_slice_end
        )
        -- Update to show: 1 entry per run, per source
            select
                l_master_id                            run_master_id,
                l_revision                             run_revision,
                current_date,
                current_timestamp                      run_completed_time,
                to_char(l_slice_start, 'DD-MON-YYYY')
                || ' to '
                || to_char(l_slice_end, 'DD-MON-YYYY') period, -- Page 182 from and to
                nvl(source, 'HALO_ICSR')               source, -- We use HALOPV as source if not data are available 
                null                                   product_code,
                dbms_lob.substr(
                    listagg(distinct product_as_reported, ', ' on overflow truncate),
                    255,
                    1)                            product_name,
                null                                   product_id,
                dbms_lob.substr(
                    listagg(distinct product_name_as_coded, ', ' on overflow truncate),
                    255,
                    1)                            product_generic_name,
                null                                   atc_codes, -- Skip
                null                                   gmdn_codes, -- Skip
                dbms_lob.substr(
                    listagg(distinct product_api, ', ' on overflow truncate),
                    255,
                    1)                            active_ingredient,
                null                                   active_ingredient_id,
                null                                   prr, -- Ignored for now
                nvl((
                    select
                        sum(quantity)
                    from
                        mart_dataquery_dec_ll l
                    where
                            l.nullified = 0
                        and upper(l.event_seriousness_death) = 'YES'
                        and l.run_master_id = l_master_id
                        and l.run_revision = l_revision
                        and l.source = v.source
                        and l.data_slice_seq_no = l_slice_seq_no
                ),
                    0)                                 count_fatals,
                nvl((
                    select
                        sum(quantity)
                    from
                        mart_dataquery_dec_ll l
                    where
                            l.nullified = 0
                        and upper(nvl(l.event_serious, l.case_serious)) = 'SERIOUS'
                        and l.run_master_id = l_master_id
                        and l.run_revision = l_revision
                        and l.source = v.source
                        and l.data_slice_seq_no = l_slice_seq_no
                ),
                    0)                                 count_sadrs,
                nvl((
                    select
                        sum(quantity)
                    from
                        mart_dataquery_dec_ll l
                    where
                            l.nullified = 0
                        and l.run_master_id = l_master_id
                        and l.run_revision = l_revision
                        and l.source = v.source
                        and l.data_slice_seq_no = l_slice_seq_no
                ),
                    0)                                 count_adrs,
                null                                   count_phts,
                null                                   count_malfunctions,
                nvl((
                    select
                        sum(quantity)
                    from
                        (
                            select
                                quantity
                            from
                                mart_dataquery_dec_ll l
                            where
                                    l.nullified = 0
                                and l.is_child_case = 1
                                and l.run_master_id = l_master_id
                                and l.run_revision = l_revision
                                and l.source = v.source
                                and l.data_slice_seq_no = l_slice_seq_no
                        )
                ),
                    0)                                 count_child,
                nvl((
                    select
                        sum(quantity)
                    from
                        mart_dataquery_dec_ll l
                    where
                            l.nullified = 0
                        and l.event_alert_term = 'Yes'
                        and l.run_master_id = l_master_id
                        and l.run_revision = l_revision
                        and l.source = v.source
                        and l.data_slice_seq_no = l_slice_seq_no
                ),
                    0)                                 count_alertterms,
                nvl((
                    select
                        sum(quantity)
                    from
                        mart_dataquery_dec_ll l
                    where
                            l.nullified = 0
                        and event_always_serious_list = 'Yes'
                        and l.run_master_id = l_master_id
                        and l.run_revision = l_revision
                        and l.source = v.source
                        and l.data_slice_seq_no = l_slice_seq_no
                ),
                    0)                                 count_imes,
                (
                    select
                        max(ror)
                    from
                        mart_dataquery_dec_drug_frequencies f
                    where
                            f.run_master_id = l_master_id
                        and f.run_revision = l_revision
                        and f.data_slice_seq_no = l_slice_seq_no
                )                                      ror,
                l_slice_seq_no,
                l_slice_start,
                l_slice_end
            from
                dual
                left join  -- This ensures that we always creates a run record also when no data are available
                 mart_dataquery_dec_ll v on v.nullified = 0
                                                     and v.run_master_id = l_master_id
                                                     and v.run_revision = l_revision
                                                     and v.data_slice_seq_no = l_slice_seq_no
            group by
                v.run_master_id,
                v.run_revision,
                v.data_slice_seq_no,
                v.source;
    -- Next slice..
        if l_slice_start > l_end then
            exit;
        else -- Next slice
            l_slice_start := l_slice_end + 1;
            if l_periodicity_months + l_periodicity_days > 0 then
                l_slice_end := add_months(l_slice_end, l_periodicity_months) + l_periodicity_days;
            else
                l_slice_end := null;
            end if;

        end if;

        l_slice_seq_no := l_slice_seq_no + 1;
    end loop;
   -- Update the workflow history
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 1,
        p_notes        => 'Data run overview table updated',
        p_pending_jobs => 0
    );  
    -- Do not complete! That is managed in the overall LL call.
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Failed to update data run table ('
                       || sqlerrm
                       || ')',
            p_pending_jobs => 0
        );
end;
/


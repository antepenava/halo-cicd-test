-- liquibase formatted sql
-- changeset HALO:1764324922515 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_dataquery_populate_dec_drug_freq.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_dataquery_populate_dec_drug_freq.sql:null:c65e4eff1f7effd531e75e4c231b4624355e9899:create

create or replace procedure halo.gom_dataquery_populate_dec_drug_freq (
    p_wf_task_instance_id in number,
    p_dec_id              in number default null,
    p_event_pt            in varchar2 default null,
    p_signal_product_name in varchar2 default null
) is 
------------------------------------------------ 
-- Purpose:            This procedure populates the data query aggregations in MART_DATAQUERY_DEC_DRUG_FREQUENCIES
-- Input/Output:       p_wf_task_instance_id: ID of the task instance configured for translation 
-- Version:            1.0, 2023-01-16
-- Changes:            1.0, Created (PSP, LRD) 
--                     2.0, psp, 2023-01-28 Updated to calculate PRR and ROR directly in the proc. Only running within same run (all revisions for cumulative counts) https://insife.atlassian.net/browse/HLP-3342
--                     3.0, psp, 2023-05-08 Added EVENT_ALERT_TERM and EVENT_ALWAYS_SERIOUS_LIST 
--                     4.0, PSP, 2023-05-21 Updated to use substance group name as the aggregation driver (instead of product name) 
--                     5.0, PSP, 2023-06-12, Updated counts to be unique per product / event (before only event was included - HLP-5261 
--                     6.0, PSP, 2023-08-10, Updated to group by substance group HLP-5932 
--                     7.0, PSP, 2023-08-25, HLP-6217 minor bug fixes to counts and aggregations + substr. on product name
--                     8.0, PSP, 2023-10-07, HLP-6423 Added category - updated copy of category and comments to look through ALL signal records for existing assessments., Added copy of Alert_ID for same product/event
  --                   9.0, PSP, 2023-10-21, Re-factored slice logic (HLP-6713) 
  --                   9.1, PSP, 2023-12-03, Updated to use configurable master_id(s) as background (current rec. revision). 
  --                   9.2, PSP, 2023-10-21, Added Scheduler logic to work with the month def. on the periodicy code list (HLP-6713) 
  --                   9.3, PSP, 2024-01-17, Added signal_product_name     
  --                   9.4, PSP, 2024-05-30, Added P_DEC_ID + related logic (allowing event-driven re-calc. of individual DECs) 
  --                   9.5, PSP, 2024-06-07, Added threshold based DEC creation, added is_analysis flag
  --                   10.0, PSP, 2024-06-09, Updated to use Page 182 HLP-9479
  --                   11.0, PSP, 2024-08-07, HLP-10033, Updated term collection filter construct from exists to in (performance) 
  --                   11.1, PSP, 2024-08-11, HLP-10081 Bug fix + perf. improvement: Refactored COLLECTIONS, updated flagging of latest DEC occurence to run separete from insert) 
  --                   11.2, PSP, 2024-08-12, HLP-10047, Updated to support config. from other records
  --                   11.3, PSP, 2024-08-16, HLP-10128, Update threshold logic for DEC analysis creation (defaults for CUM values) 
  --                   11.4, PSP, 2024-08-22 General robustnes: Added substr. to 500 for analysis name field. 
 
  ----------------------------------------------  
    l_comparatorsources    varchar2(4000);
    l_cumulativedate       date;
    l_count                number := 0;
    l_master_id            number;
    l_revision             number;
    l_supressuntil         number;
    l_suppresswhenlinked   number;
 
    -- Threshold placeholders
    l_prr_th               number;
    l_ror_th               number;
    l_chi_th               number;
    l_eb5_th               number;
    l_dec_count            number;
    l_prr_cum_th           number;
    l_ror_cum_th           number;
    l_preservename         varchar2(500 char);
    l_linkedconfigid       number;
    l_linkedconfigrevision number;
begin
    begin
        if p_dec_id is not null then
            select
                run_master_id
            into l_master_id
            from
                mart_dataquery_dec_drug_frequencies
            where
                id = p_dec_id;

        else
            l_master_id := gom_get_instance_master_id(p_wf_task_instance_id);
        end if;

        l_revision := gom_current_prec_revision(l_master_id);
    end;
 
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
                child_id = nvl(l_linkedconfigid /* linked record filter */, l_master_id)
            and child_revision = nvl(l_linkedconfigrevision, l_revision);

    exception
        when others then
            l_linkedconfigid := null;
            l_linkedconfigrevision := null;
    end;

    begin
        select
            child_char255_34,
            child_date_3
        into
            l_comparatorsources,
            l_cumulativedate
        from
            gom_process_child
        where
                child_id = nvl(l_linkedconfigid /* linked record filter */, l_master_id)
            and child_revision = nvl(l_linkedconfigid, l_revision)
            and page_id = 182;

    exception
        when others then
            null;
    end;
 
    -- If comparator source(s) is defined then calculate statistics. Otherwise we just make a line list
    if l_comparatorsources is not null then
        if p_dec_id is null then -- Only handle workflows if not running in update-individual-DEC mode
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Aggregating data..',
                p_pending_jobs => 0
            );
        end if;

        commit;
 
        -- Reset
        l_count := 0;
 
        -- Create slices relevant for the selected product/event    
        for r in (
            select distinct
                run_master_id,
                run_revision,
                event_pt,
                source,
                signal_product_name,
                data_slice_seq_no
            from
                mart_dataquery_dec_ll
            where
                source not in ( 'Sales data' )
                and nullified = 0
                and run_master_id = l_master_id
                and run_revision = l_revision
            -- Required to allow run of individual DECs
                and event_pt = nvl(p_event_pt, event_pt)
                and signal_product_name = nvl(p_signal_product_name, signal_product_name)
        ) loop
            if p_dec_id is not null then
                l_preservename := null;
                select
                    substr(analysis_name, 1, 500)
                into l_preservename
                from
                    mart_dataquery_dec_drug_frequencies
                where
                    id = p_dec_id;

                delete from mart_dataquery_dec_drug_frequencies
                where
                    id = p_dec_id;

            end if;

            begin
                insert into mart_dataquery_dec_drug_frequencies (
                    id,
                    active_ingredient,
                    active_ingredient_id,
                    product_id,
                    product_code,
                    product_name,
                    product_additional_monitoring,
                    prr,
                    prr_cumulative,
                    ror,
                    ror_cumulative,
                    eb05,
                    eb05_cumulative,
                    ch_sq,
                    ch_sq_cumulative,
                    event_pt,
                    event_pt_code,
                    source,
                    run_master_id,
                    run_revision,
                    dec_count,
                    dec_count_cumulative,
                    event_soc,
                    alert_id,
                    event_alert_term,
                    event_always_serious_list,
                    substance_group_name,
                    child_count,
                    fatal_count,
                    comments,
                    category,
                    data_slice_seq_no,
                    signal_product_name,
                    b,
                    c,
                    d,
                    bc,
                    cc,
                    dc,
                    product_group,
                    data_slice_start,
                    data_slice_end,
                    batch_no,
                    collections,
                    quantity, -- SALES DATA
                    exposure, -- SALES DATA
                    quantity_cum, -- SALES DATA
                    exposure_cum, -- SALES DATA
                    latest_occurence,
                    reporting_rate,
                    reporting_portion,
                    reporting_rate_cum,
                    reporting_portion_cum,
                    analysis_name,
                    is_analysis
                )
                  -- Slice details (ignore slices that are already covered in previous revisions - they can be included in line lists for cumulative counts, but are skipped in these calculations)
                    with dates as (
                        select distinct
                            data_slice_seq_no,
                            data_slice_start,
                            data_slice_end
                        from
                            mart_dataquery_dec_ll
                        where
                                run_master_id = l_master_id
                            and run_revision = l_revision
                            and source not in ( 'Sales data' )
                    )
                  -- Generate stats.
                    select
                        nvl(p_dec_id, mart_dataquery_dec_drug_frequencies_seq.nextval),
                        active_ingredient,
                        active_ingredient_id,
                        product_id,
                        product_code,
                        product_name,
                        product_additional_monitoring,
                        null prr,
                        null prr_cumulative,
                        null ror,
                        null ror_cum,
                        null eb05,
                        null eb05_cumulative,
                        null chsq,
                        null chsq_cum,
                        event_pt,
                        event_pt_code,
                        source,
                        run_master_id,
                        run_revision,
                        null dec_count,
                        null dec_count_cumulative,
                        null event_soc,
                        alert_id,
                        null event_alert_term,
                        null event_always_serious_list,
                        substance_group_name,
                        null child_count,
                        null fatal_count,
                        comments,
                        category,
                        data_slice_seq_no,
                        signal_product_name,
                        null b,
                        null c,
                        null d,
                        null bc,
                        null cc,
                        null dc,
                        product_group,
                        data_slice_start,
                        data_slice_end,
                        batch_no,
                        (
                            select
                                listagg(distinct m.master_id, ', ' on overflow truncate)
                            from
                                     gom_process_master m
                                join meddra_x_collection x on x.collection_id = m.master_id
                                                              and x.collection_revision = m.revision
                            where
                                    m.current_revision = 1
                                and m.master_deactivated = 0
                                and master_coreprocess = 20 /* Labelling */
                                and event_pt_code = x.meddra_pt_code
                        )    collections,
                    
                    -- Sales quantity and exposure
                        null quantity,
                        null exposure,
                        null quantity_cum,
                        null exposure_cum,
                        null as latest_occurence,
                        null as reporting_rate,
                        null as reporting_portion,
                        null as reporting_rate_cum,
                        null as reporting_portion_cum,
                        substr(
                            nvl(l_preservename, signal_product_name
                                                || ' - '
                                                || event_pt),
                            1,
                            500
                        ),
                        case
                            when p_dec_id is not null then
                                1
                            else
                                null
                        end  is_analysis
                    from
                        (
                            select distinct
                                listagg(distinct t1.product_api, ', ') as active_ingredient,
                                null                                   as active_ingredient_id,
                                max(product_id)                        as product_id,
                                null                                   as product_code,
                                substr(
                                    listagg(distinct t1.product_name_as_coded, ', ' on overflow truncate ' [...]'),
                                    1,
                                    255)                            as product_name,
                                null                                   as product_additional_monitoring,
                                t1.event_pt,
                                t1.event_pt_code,
                                listagg(distinct t1.source, ', ')      as source,
                                t1.run_master_id,
                                t1.run_revision, 
                        -- Copy existing alert reference from similar product/event combinations
                                (
                                    select
                                        alert_id
                                    from
                                        (
                                            select
                                                s.alert_id
                                            from
                                                mart_dataquery_dec_drug_frequencies s
                                            where
                                                    s.signal_product_name = t1.signal_product_name
                                                and s.event_pt = t1.event_pt
                                                and alert_id is not null
                                            order by
                                                run_master_id,
                                                run_revision desc,
                                                s.data_slice_seq_no desc
                                        )
                                    where
                                        rownum = 1
                                )                                      as alert_id, /* Look in ALL records - not just the current */
                                substance_group_name,
                                (
                                    select
                                        substr('Previous assessment: ' || comments, 1, 4000)
                                    from
                                        (
                                            select
                                                s.comments
                                            from
                                                mart_dataquery_dec_drug_frequencies s
                                            where
                                                    s.signal_product_name = t1.signal_product_name
                                                and s.event_pt = t1.event_pt
                                                and comments is not null
                                            order by
                                                run_master_id,
                                                run_revision desc,
                                                s.data_slice_seq_no desc
                                        )
                                    where
                                        rownum = 1
                                )                                      as comments, /* Look in ALL records - not just the current */
                                (
                                    select
                                        category
                                    from
                                        (
                                            select
                                                s.category
                                            from
                                                mart_dataquery_dec_drug_frequencies s
                                            where
                                                    s.signal_product_name = t1.signal_product_name
                                                and s.event_pt = t1.event_pt
                                                and comments is not null
                                            order by
                                                run_master_id,
                                                run_revision desc,
                                                s.data_slice_seq_no desc
                                        )
                                    where
                                        rownum = 1
                                )                                      as category, /* Look in ALL records - not just the current */
                                t1.data_slice_seq_no,
                                t1.signal_product_name,
                                t1.product_group,
                                (
                                    select
                                        d.data_slice_start
                                    from
                                        dates d
                                    where
                                        d.data_slice_seq_no = t1.data_slice_seq_no
                                )                                      data_slice_start,
                                (
                                    select
                                        d.data_slice_end
                                    from
                                        dates d
                                    where
                                        d.data_slice_seq_no = t1.data_slice_seq_no
                                )                                      data_slice_end,
                                listagg(distinct lot_no, ', ')         batch_no
                            from
                                mart_dataquery_dec_ll t1
                            where
                                    t1.run_master_id = r.run_master_id
                                and t1.run_revision = r.run_revision
                                and t1.event_pt = r.event_pt
                                and t1.source = r.source
                                and t1.signal_product_name = r.signal_product_name
                                and t1.data_slice_seq_no = r.data_slice_seq_no
                            group by
                                run_master_id,
                                run_revision,
                                signal_product_name,
                                substance_group_name,
                                event_pt,
                                event_pt_code,
                                event_soc,
                                data_slice_seq_no,
                                source,
                                product_group
                        ) main;

                l_count := l_count + 1;
            exception
                when others then
                    if p_dec_id is null then
                        gom_update_task_notes(
                            p_instance_id  => p_wf_task_instance_id,
                            p_flag         => 1,
                            p_notes        => 'Failed to aggr. table ('
                                       || sqlerrm
                                       || ' '
                                       || dbms_utility.format_error_backtrace
                                       || ')',
                            p_pending_jobs => 0
                        );

                    end if;
            end;

            commit;
        end loop;
 
        -- Flag latest occurence
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Flagging latest DEC occurence',
            p_pending_jobs => 0
        );

        if p_dec_id is null then
            update mart_dataquery_dec_drug_frequencies f
            set
                f.latest_occurence =
                    case
                        when f.data_slice_seq_no = (
                            select
                                max(m.data_slice_seq_no)
                            from
                                mart_dataquery_dec_drug_frequencies m
                            where
                                    m.run_master_id = f.run_master_id
                                and m.run_revision = f.run_revision
                                and m.signal_product_name = f.signal_product_name
                                and m.event_pt = f.event_pt
                        )                     then
                            1
                        when source = 'Sales data' then
                            1
                        else
                            0
                    end
            where
                    f.run_master_id = l_master_id
                and f.run_revision = l_revision;

        end if;
 
        -- Statistics - we do these one by one with commit between to avoid killing the db session memory

        if p_dec_id is null then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Calculating counts: B',
                p_pending_jobs => 0
            );
        end if;
        -- B
        update mart_dataquery_dec_drug_frequencies f
        set
            b = (
                select
                    nullif(
                        sum(quantity),
                        0
                    )
                from
                    mart_dataquery_dec_ll l
                where
                    source not in ( 'Sales data' )
                    and l.nullified = 0
                    and l.run_master_id = f.run_master_id
                    and l.run_revision = f.run_revision
                    and l.data_slice_seq_no = f.data_slice_seq_no
                    and l.event_pt != f.event_pt
                    and l.signal_product_name = f.signal_product_name
            )
        where
                f.run_master_id = l_master_id
            and f.run_revision = l_revision
            and id = nvl(p_dec_id, id);

        commit;
        if p_dec_id is null then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'C',
                p_pending_jobs => 0
            );
        end if;
        -- C
        update mart_dataquery_dec_drug_frequencies f
        set
            c = (
                select
                    nullif(
                        sum(quantity),
                        0
                    )
                from
                    (
                        select
                            signal_product_name,
                            event_pt,
                            case_initial_receipt_date,
                            quantity
                        from
                                 mart_dataquery_dec_ll ll
                            join gom_process_master m on m.master_id = ll.run_master_id
                                                         and m.revision = ll.run_revision
                        where
                                m.master_deactivated = 0
                            and nvl(event_pt, '-') != '-' -- Avoid using data without event details - i.e., sales data
                            and ll.nullified = 0
                            and ll.case_initial_receipt_date >= nvl(l_cumulativedate, ll.case_initial_receipt_date)
                            and source not in ( 'Sales data' )
                            and m.master_id in (
                                select
                                    regexp_substr(l_comparatorsources, '[^:]+', 1, level)
                                from
                                    dual
                                connect by
                                    regexp_substr(l_comparatorsources, '[^:]+', 1, level) is not null
                            )
                    ) l
                where
                        l.case_initial_receipt_date <= f.data_slice_end
                    and l.case_initial_receipt_date >= f.data_slice_start
                    and l.event_pt = f.event_pt
                    and l.signal_product_name != f.signal_product_name
            )
        where
                f.run_master_id = l_master_id
            and f.run_revision = l_revision
            and id = nvl(p_dec_id, id);

        commit;
        if p_dec_id is null then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'D',
                p_pending_jobs => 0
            );
        end if;
        -- D
        update mart_dataquery_dec_drug_frequencies f
        set
            d = (
                select
                    nullif(
                        sum(quantity),
                        0
                    )
                from
                    (
                        select
                            signal_product_name,
                            event_pt,
                            case_initial_receipt_date,
                            quantity
                        from
                                 mart_dataquery_dec_ll ll
                            join gom_process_master m on m.master_id = ll.run_master_id
                                                         and m.revision = ll.run_revision
                        where
                                m.master_deactivated = 0
                            and nvl(event_pt, '-') != '-' -- Avoid using data without event details - i.e., sales data
                            and ll.nullified = 0
                            and ll.case_initial_receipt_date >= nvl(l_cumulativedate, ll.case_initial_receipt_date)
                            and source not in ( 'Sales data' )
                            and m.master_id in (
                                select
                                    regexp_substr(l_comparatorsources, '[^:]+', 1, level)
                                from
                                    dual
                                connect by
                                    regexp_substr(l_comparatorsources, '[^:]+', 1, level) is not null
                            )
                    ) l
                where
                        l.case_initial_receipt_date <= f.data_slice_end
                    and l.case_initial_receipt_date >= f.data_slice_start
                    and l.event_pt != f.event_pt
                    and l.signal_product_name != f.signal_product_name
            )
        where
                f.run_master_id = l_master_id
            and f.run_revision = l_revision
            and id = nvl(p_dec_id, id);

        commit;
        if p_dec_id is null then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'B CUMULATIVE',
                p_pending_jobs => 0
            );
        end if;
        -- BC
        update mart_dataquery_dec_drug_frequencies f
        set
            bc = (
                select
                    nullif(
                        sum(quantity),
                        0
                    )
                from
                    mart_dataquery_dec_ll l
                where
                    source not in ( 'Sales data' )
                    and l.nullified = 0
                    and l.run_master_id = f.run_master_id
                    and l.case_initial_receipt_date >= nvl(l_cumulativedate, l.case_initial_receipt_date)
                    and l.event_pt != f.event_pt
                    and l.signal_product_name = f.signal_product_name
            )
        where
                f.run_master_id = l_master_id
            and f.run_revision = l_revision
            and id = nvl(p_dec_id, id);

        commit;
        if p_dec_id is null then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'C CUMULATIVE',
                p_pending_jobs => 0
            );
        end if;
        -- CC
        update mart_dataquery_dec_drug_frequencies f
        set
            cc = (
                select
                    nullif(
                        sum(quantity),
                        0
                    )
                from
                    (
                        select
                            signal_product_name,
                            event_pt,
                            case_initial_receipt_date,
                            quantity
                        from
                                 mart_dataquery_dec_ll ll
                            join gom_process_master m on m.master_id = ll.run_master_id
                                                         and m.revision = ll.run_revision
                        where
                                m.master_deactivated = 0
                            and nvl(event_pt, '-') != '-' -- Avoid using data without event details - i.e., sales data
                            and ll.nullified = 0
                            and ll.case_initial_receipt_date >= nvl(l_cumulativedate, ll.case_initial_receipt_date)
                            and source not in ( 'Sales data' )
                            and m.master_id in (
                                select
                                    regexp_substr(l_comparatorsources, '[^:]+', 1, level)
                                from
                                    dual
                                connect by
                                    regexp_substr(l_comparatorsources, '[^:]+', 1, level) is not null
                            )
                    ) l
                where
                        l.case_initial_receipt_date <= f.data_slice_end /* Do not exceed the current slice end data for cum. */
                    and l.event_pt = f.event_pt
                    and l.signal_product_name != f.signal_product_name
            )
        where
                f.run_master_id = l_master_id
            and f.run_revision = l_revision
            and id = nvl(p_dec_id, id);

        commit;
        if p_dec_id is null then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'D CUMULATIVE',
                p_pending_jobs => 0
            );
        end if;
        -- DC
        begin
            update mart_dataquery_dec_drug_frequencies f
            set
                dc = (
                    select
                        nullif(
                            sum(quantity),
                            0
                        )
                    from
                        (
                            select
                                signal_product_name,
                                event_pt,
                                case_initial_receipt_date,
                                quantity
                            from
                                     mart_dataquery_dec_ll ll
                                join gom_process_master m on m.master_id = ll.run_master_id
                                                             and m.revision = ll.run_revision
                            where
                                    m.master_deactivated = 0
                                and nvl(event_pt, '-') != '-' -- Avoid using data without event details - i.e., sales data
                                and ll.nullified = 0
                                and ll.case_initial_receipt_date >= nvl(l_cumulativedate, ll.case_initial_receipt_date)
                                and source not in ( 'Sales data' )
                                and m.master_id in (
                                    select
                                        regexp_substr(l_comparatorsources, '[^:]+', 1, level)
                                    from
                                        dual
                                    connect by
                                        regexp_substr(l_comparatorsources, '[^:]+', 1, level) is not null
                                )
                        ) l
                    where
                            l.case_initial_receipt_date <= f.data_slice_end /* Do not exceed the current slice end data for cum. */
                        and l.event_pt != f.event_pt
                        and l.signal_product_name != f.signal_product_name
                )
            where
                    f.run_master_id = l_master_id
                and f.run_revision = l_revision
                and id = nvl(p_dec_id, id);

        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 0,
                    p_notes        => 'DC calculation failed',
                    p_pending_jobs => 0
                );
        end;

        commit;
        if p_dec_id is null then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'COUNTS',
                p_pending_jobs => 0
            );
        end if;

        update mart_dataquery_dec_drug_frequencies f
        set
            dec_count = (
                select
                    sum(quantity)
                from
                    mart_dataquery_dec_ll l
                where
                    source not in ( 'Sales data' )
                    and l.nullified = 0
                    and l.run_master_id = f.run_master_id
                    and l.run_revision = f.run_revision
                    and l.data_slice_seq_no = f.data_slice_seq_no
                    and l.event_pt = f.event_pt
                    and l.signal_product_name = f.signal_product_name
            ),
            dec_count_cumulative = (
                select
                    sum(quantity)
                from
                    mart_dataquery_dec_ll l
                where
                    source not in ( 'Sales data' )
                    and l.nullified = 0
                    and l.run_master_id = f.run_master_id
                    and l.event_pt = f.event_pt
                    and l.signal_product_name = f.signal_product_name
            ),
            event_alert_term = (
                select
                    sum(quantity)
                from
                    mart_dataquery_dec_ll l
                where
                    source not in ( 'Sales data' )
                    and l.nullified = 0
                    and l.signal_product_name = f.signal_product_name
                    and l.event_pt = f.event_pt
                    and l.run_master_id = f.run_master_id
                    and l.run_revision = f.run_revision
                    and l.data_slice_seq_no = f.data_slice_seq_no
                    and l.event_alert_term = 'Yes'
            ),
            event_always_serious_list = (
                select
                    sum(quantity)
                from
                    mart_dataquery_dec_ll l
                where
                    source not in ( 'Sales data' )
                    and l.nullified = 0
                    and l.signal_product_name = f.signal_product_name
                    and l.event_pt = f.event_pt
                    and l.run_master_id = f.run_master_id
                    and l.run_revision = f.run_revision
                    and l.data_slice_seq_no = f.data_slice_seq_no
                    and l.event_always_serious_list = 'Yes'
            ),
            child_count = nvl((
                select
                    sum(quantity)
                from
                    (
                        select
                            l.quantity
                        from
                            mart_dataquery_dec_ll l
                        where
                            source not in('Sales data')
                            and l.nullified = 0
                            and is_child_case = 1
                            and l.run_master_id = l_master_id
                            and l.run_revision = l_revision
                            and l.signal_product_name = f.signal_product_name
                            and l.event_pt = f.event_pt
                            and l.data_slice_seq_no = f.data_slice_seq_no
                    )
            ),
                              0),
            fatal_count = (
                select
                    sum(quantity)
                from
                    (
                        select
                            l.quantity
                        from
                            mart_dataquery_dec_ll l
                        where
                            source not in ( 'Sales data' )
                            and l.nullified = 0
                            and upper(l.event_seriousness_death) = 'YES'
                            and l.run_master_id = l_master_id
                            and l.run_revision = l_revision
                            and l.signal_product_name = f.signal_product_name
                            and l.event_pt = f.event_pt
                            and l.data_slice_seq_no = f.data_slice_seq_no
                    )
            ),
            quantity = (
                select
                    sum(quantity)
                from
                    mart_dataquery_dec_ll l
                where
                        l.run_master_id = f.run_master_id
                    and l.run_revision = f.run_revision
                    and l.data_slice_seq_no = f.data_slice_seq_no
                    and l.source = 'Sales data'
                    and upper(l.signal_product_name) = upper(f.signal_product_name)
            ),
            exposure = (
                select
                    sum(exposure)
                from
                    mart_dataquery_dec_ll l
                where
                        l.run_master_id = f.run_master_id
                    and l.run_revision = f.run_revision
                    and l.data_slice_seq_no = f.data_slice_seq_no
                    and l.source = 'Sales data'
                    and upper(l.signal_product_name) = upper(f.signal_product_name)
            ),
            quantity_cum = (
                select
                    sum(quantity)
                from
                    mart_dataquery_dec_ll l
                where
                        l.run_master_id = f.run_master_id
                    and l.run_revision = f.run_revision
                    and l.source = 'Sales data'
                    and upper(l.signal_product_name) = upper(f.signal_product_name)
            ),
            exposure_cum = (
                select
                    sum(exposure)
                from
                    mart_dataquery_dec_ll l
                where
                        l.run_master_id = f.run_master_id
                    and l.run_revision = f.run_revision
                    and l.source = 'Sales data'
                    and upper(l.signal_product_name) = upper(f.signal_product_name)
            )
        where
                f.run_master_id = l_master_id
            and f.run_revision = l_revision
            and id = nvl(p_dec_id, id);

        commit;
        if p_dec_id is null then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Stats',
                p_pending_jobs => 0
            );
        end if;
        -- 2nd iteration statistics (using counts above)
        if p_dec_id is null then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Calculating statistics',
                p_pending_jobs => 0
            );
        end if;

        update mart_dataquery_dec_drug_frequencies f
        set
            prr = ( dec_count / ( dec_count + b ) ) / ( c / ( c + d ) ),
            prr_cumulative = ( dec_count_cumulative / ( dec_count_cumulative + bc ) ) / ( cc / ( cc + dc ) ),
            ror = round(
                exp(ln((dec_count * d) /(b * c)) -(1.96 * sqrt((1 / dec_count) +(1 / b) +(1 / c) +(1 / d)))),
                2
            ),
            ror_cumulative = round(
                exp(ln((dec_count_cumulative * dc) /(bc * cc)) -(1.96 * sqrt((1 / dec_count_cumulative) +(1 / bc) +(1 / cc) +(1 / dc)
                ))),
                2
            ),
            ch_sq = round(
                sqrt(power(((dec_count * d) -(b * c)), 2) *(dec_count + b + c + d) /((dec_count + b) *(c + d) *(dec_count + c) *(b + d
                ))),
                2
            ),
            ch_sq_cumulative = round(
                sqrt(power(((dec_count_cumulative * dc) -(bc * cc)), 2) *(dec_count_cumulative + bc + cc + dc) /((dec_count_cumulative
                + bc) *(cc + dc) *(dec_count_cumulative + cc) *(bc + dc))),
                2
            ),
            b = round(b, 3),
            c = round(c, 3),
            d = round(d, 3),
            bc = round(bc, 3),
            cc = round(cc, 3),
            dc = round(dc, 3),
            reporting_rate = round(dec_count / nullif(quantity, 0),
                                   4),
            reporting_portion = round(dec_count / nullif(c, 0),
                                      4),
            reporting_rate_cum = round(dec_count_cumulative / nullif(quantity_cum, 0),
                                       4),
            reporting_portion_cum = round(dec_count_cumulative / nullif(cc, 0),
                                          4)
        where
                f.run_master_id = l_master_id
            and f.run_revision = l_revision
            and id = nvl(p_dec_id, id);

        commit;
                -- Update the workflow history
        if p_dec_id is null then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Aggr. table updated.',
                p_pending_jobs => 0
            );
        end if;
 
    -- Remove rows not fulfiling thresholds (page 272)
        if p_dec_id is null then
            begin
                select
                    nvl(child_num_1, -1),
                    nvl(child_num_2, -1),
                    nvl(child_num_12, -1),
                    nvl(child_num_4, -1),
                    nvl(child_num_6, 1),
                    nvl(child_num_7, -1),
                    nvl(child_num_8, -1)
                into
                    l_prr_th,
                    l_ror_th,
                    l_chi_th,
                    l_eb5_th,
                    l_dec_count,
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
                        p_notes        => 'Auto-create DEC configurations not found - create manually',
                        p_pending_jobs => 0
                    );
            end;
 
        -- Auto-flag records which are used for analysis (above threshold)
            update mart_dataquery_dec_drug_frequencies
            set
                is_analysis = 1
            where
                    run_master_id = l_master_id
                and run_revision = l_revision
                and ( nvl(ror, -1) >= l_ror_th
                      and nvl(prr, -1) >= l_prr_th
                      and nvl(dec_count, -1) >= l_dec_count
                      and nvl(eb05, -1) >= l_eb5_th
                      and nvl(prr_cumulative, -1) >= l_prr_cum_th
                      and nvl(ror_cumulative, -1) >= l_ror_cum_th );

            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Auto-created analysis records above threshold',
                p_pending_jobs => 0
            );

        end if;

    else
        if p_dec_id is null then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Skipping aggregations as background data source is not selected',
                p_pending_jobs => 0
            );

        end if;
    end if;
 
        -- Add default analysis (no product/event filters) and no calculations
    begin
        insert into mart_dataquery_dec_drug_frequencies (
            id,
            source,
            run_master_id,
            run_revision,
            signal_product_name,
            event_pt,
            analysis_name,
            is_analysis
        ) values ( mart_dataquery_dec_drug_frequencies_seq.nextval,
                   'HALOPV',
                   l_master_id,
                   l_revision,
                   null,
                   null,
                   'All (default)',
                   1 );

    end;

    commit;
 
    -- 30-5-2024 PSP, THIS SECTION NEEDS TO BE UPDATED TO SUPPORT EVENT DRIVEN EXECUTION (FOR SPECIFIC DEC)
    if p_dec_id is null then
        gom_dataquery_populate_mart_run(p_wf_task_instance_id);
    end if;
exception
    when others then
        if p_dec_id is null then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to aggr. table ('
                           || sqlerrm
                           || ' '
                           || dbms_utility.format_error_backtrace
                           || ')',
                p_pending_jobs => 0
            );
        end if;

        raise;
end;
/


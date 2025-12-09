-- liquibase formatted sql
-- changeset HALO:1764324923420 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_dataquery_populate_dec_ll.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_dataquery_populate_dec_ll.sql:null:c81472e558acc0cb7ae3c8f01e4d148eed4450b5:create

create or replace procedure halo.gom_dataquery_populate_dec_ll (
    p_wf_task_instance_id in number
) is  
------------------------------------------------  
-- Purpose:            This procedure populates the data query case line listing based on the filters setup on page 143 
 
--                     Note: This is the main orchastration automation for signal data - it pulls from other procedures and functions, but is key to the overall functionality of the signal module.
--                     Note on Drug vs. Device data: ICSRs are pulled from a "materialized table" - Device cases are pulled from the live data (in the current model (25-07-2024))
 
 
-- Input/Output:       p_wf_task_instance_id: ID of the task instance configured for translation  
-- Version:            1.0, 2023-01-11 
-- Changes:            1.0, Created (PSP) https://insife.atlassian.net/browse/HLP-3342 
--                     2.0, PSP, Added EVENT_ALERT_TERM and EVENT_ALWAYS_SERIOUS_LIST  
--                     3.0, PSP, Added AND SUBSTANCE_GROUP_NAME,  
--                     4.0, PSP, 25-05-2023 Fixed error in substance filter 
--                     5.0, PSP, 2023_05_27, JUNO-95 - Child case count logic updated  
--                     6.0, 2023-06-05, Minor bug fix in the is_child count to handle blank dates HLP-5253 
--                     7.0, 2023-08-04, Additional changes to handle MSK values + timestamps in is_child counts, HLP-5253 
--                     8.0, PSP, 2023-08-10, Updated to group by substance group HLP-5932  
--                     9.0, PSP, 2023-08-20, HLP-6148. Added coded drug name freetext search, Added Product group filter. Fixed null-error in is_child_case column. Updated the join that adds substance details to get distinct substances from the map rather than the 1:1 product link from the G_K table.  
--                     10.0, PSP, 2023-08-25, HLP-6217 minor bug fixes to counts and aggregations. Fixed date formats. 
--                     11.0, PSP, 2023-09-04, Updated the product as coded to use the DRUG_NAME_OVERRIDE value  
--                     12.0, PSP, 2023-09-05, Updated DLP and Record state logic (new switch on child_num_21) 
--                     13.0, PSP, 2023-09-12, HLP-6279: Logic to determine child cases updated to use actual values rather than ucum (Year vs. "a") as the datasource is a denormalized view and not the raw data 
--                     14.0, PSP, 2023-09-19, HLP-6410: Corrected data filters to run against c.1.5 instead of c.1.4 
--                     15.0, PSP, 2023-09-20, HLP-6423: Updated to select distinct rows (to make it robust against duplicate data in the product configuration), added YEARS_NUMMERIC
--                     16.0, PSP, 2023-09-21, HLP-4376: Added Patient sex / age group filters  
  --                   17.0, PSP, 2023-09-29, HLP-6279: Child count logic updated to support use of year / month/year in DOB as only age info.
  --                   18.0, PSP, 2023-10-03, HLP-6533: Updated date filter (completion check to use master_workflow_complete), Updated distinct group to exclude use of the Substance (should only use substance groups) 
  --                   19.0, PSP, 2023-10-04, HLP-6541: Updated copy logic to include Category, and only copy for unique event/product/report IDs + column size fixes (limits)
  --                   20.0, PSP, 2023-10-04, Updated to default to API name (substance name) if no product group is configured. Corrected field size limits.
  --                   21.0, PSP, 2023-10-15, Updated DLP filter options (https://insife.atlassian.net/browse/HLP-6216) 
  --                   22.0, PSP, 2023-10-21, Re-factored slice logic, added Scheduler logic to work with the month def. on the periodicy code list (HLP-6713)
  --                   22.1, PSP, 2024-01-16, Added strength + quantity columns + default values
  --                   22.2, PSP, 2024-01-22, Added event interval fields (HLP-6713)  
  --                   22.3, PSP, 2024-02-25, Added CPM sales data 
  --                   22.4, PSP, 2024-03-03, Updated to allow re-run of the step (added P_WF_TASK_INSTANCE_ID to the metadata) 
  --                   23.0, PSP, 2023-11-09, HLP-7035, updated CHILD_CHAR255_19 (product name filter) to support multiple values  
  --                   24.0, PSP, 2023-11-11, HLP-7076 Not pulled back to core. DKMA specific logic.
  --                   25.0, psp, 2023-11-19, Correted case country (from event- to reporter country) HLP-7058 
  --                   26.0, psp, 2024-06-27, Updated Substance filter and product
  --                   27.0, RKD, 2024-07-03, Updating insert statment "INSERT INTO MART_DATAQUERY_DEC_LL " from row number 302, and using preloaded custom table to fetch the data
  --                   28.0, ABN, 2024-07-04, updated vigibase and it's code ('5','vigibase') and l_otherSources count for rerun 
  --                   29.0, PSP, 2024-06-09, Updated to use Page 182 HLP-9479
  --                   30.0, PSP, 2024-07-23, Updated to include completion_date logic HLP-9023 
  --                   31.0, PSP, 2024-07-23, Added l_parentChildCollectionId to calculate child cases based on configurable meddra collection
  --                   32.0, PSP, 2024-07-25, Added Device data HLP-9857 
  --                   33.0, VO,  2024-07-28, SUBSTR(m."EVENT_HLT", 100) EVENT_HLT_NAME change it to m."EVENT_HLT" as not showing on the UI HLP-8959
  --                   33.1, GK,  2024-07-29, HLP-8681 Added DBMS_LOB.SUBSTR around DATAELEMENT_VALUE and TO_CLOB around P_WF_TASK_INSTANCE_ID before insert to DATAELEMENT_VALUE
  --                   33.2, psp, 2024-07-30, HLP-9857: Device filters and slicing. General update: Logic to ensure that we only have the latest occurence of a case in the revision lost during refactorinng. Added as last-step "cleanup" (nullifying cases which are not latest occurence) 
  --                   33.3, PSP, 2024-08-07, HLP-10033, Updated term collection filter construct from exists to in (performance) 
  --                   33.4, PSP, 2024-08-12, HLP-10047, Updated to support config. from other records
  --                   33.5, PSP, 2024-08-12, HLP-10057, Updated IMDRF filter logic to use term_level_x_collections
  --                   33.6, PSP, 2024-08-14, HLP-10020, Updated logic that copies category and comments to look in all runs
  --                   33.7, UKS, 2024-08-14, Added strength value and unit (HLP-10103)
  --                   34.8, PSP, 2024-08-17, HLP-10134 Added DATASHEET_LISTEDNESS  
  --                   35.0, PSP, 2024-10-29, Updated IMDRF_FULL > IMDRF to align with changes to the IMDRF structure. 
------------------------------------------------   
    l_master_id               number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision                number := gom_current_prec_revision(l_master_id);
    l_meddraversion           varchar2(10) := gom_get_common_profile_value('Dictionaries', 'MedDRA version');
    l_parentchildcollectionid number := to_number ( gom_get_common_profile_value('Signal', 'Parent / Child collection ID') );
    l_source                  varchar2(100);
    l_periodicity_days        number;
    l_periodicity_months      number;
    l_start                   date;
    l_end                     date;
    l_slice_start             date;
    l_slice_end               date;
    l_slice_seq_no            number;
    l_slice_seq_no_start      number;
    l_filterdateconfig        number;
    l_deviceseriousnessconfig varchar2(1000);
    l_deviceimdrfcolfilter    varchar2(1000);
    l_pending                 varchar2(10);
    l_extstatus               number;
    l_halosourceid            varchar2(10) := 'HALO_ICSR';
    l_meddracodeextsources    number := 0; /* Experimental setting - turned off for now */
    l_defaultquantity         number := 1;
    l_othersources            number;
    l_halosource              number;
    l_salessource             number;
    l_cumulativestart         date;
    l_count                   number;
    l_label                   varchar2(100);
    l_linkedconfigid          number;
    l_linkedconfigrevision    number;
begin  
    
    -- Park this automation for the backend to handle - it is too heavy for sync. processing.
    if v('APP_USER') is not null then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 0,
            p_notes        => 'Waiting for automation',
            p_pending_jobs => 0
        );

        return;
    end if;

    select
        count(1)
    into l_label
    from
        mart_dataquery_dec_ll;
 
    -- Note that we flag the step (to make sure the backend process is not picking it up if it should take more than 2 minutes. This is needed since we commit during the procedure)
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 1,
        p_notes        => 'Automation triggered on '
                   || to_char(current_date, 'DD-MON-YYYY HH24:MI:SS')
                   || ' for Entity '
                   || sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        p_pending_jobs => 0
    );

    commit;
 
 
    -- Clear data if we run for the first time
    begin
        select
            count(1)
        into l_pending
        from
            gom_master_metadata
        where
                master_id = l_master_id
            and master_revision = l_revision
            and dataelement_name = 'GOM_DATAQUERY_POPULATE_DEC_LL'
            and dbms_lob.substr(dataelement_value, 3000) = p_wf_task_instance_id;

    exception
        when others then
            l_pending := 0;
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
            child_date_2,
            child_char255_33,
            nvl(child_num_30, 0),
            nvl(child_date_3, child_date_1),
            child_char255_30,
            child_char255_31
        into
            l_periodicity_days,
            l_periodicity_months,
            l_start,
            l_end,
            l_source,
            l_filterdateconfig,
            l_cumulativestart,
            l_deviceseriousnessconfig,
            l_deviceimdrfcolfilter
        from
            gom_process_child
        where
                page_id = 182
            and child_id = nvl(l_linkedconfigid /* linked record filter */, l_master_id)
            and child_revision = nvl(l_linkedconfigrevision, l_revision);

        select
            count(1)
        into l_othersources
        from
            (
                select
                    regexp_substr(l_source, '[^:]+', 1, level) s
                from
                    dual
                connect by
                    regexp_substr(l_source, '[^:]+', 1, level) is not null
            )
        where
            s > 1;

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
        delete from mart_dataquery_dec_drug_frequencies
        where
                run_master_id = l_master_id
            and run_revision = l_revision;

        commit;
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Cleared the drug-event frequency table',
            p_pending_jobs => 0
        );

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to clear the drug-event frequency table',
                p_pending_jobs => 0
            );

            commit;
    end;

    if l_pending = 0 then 
 
            -- Clear existing series (current revision only) 
        select
            count(1)
        into l_count
        from
            mart_dataquery_dec_ll
        where
                run_master_id = l_master_id
            and run_revision = l_revision;

        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Clearing data - count: '
                       || l_count
                       || ' (first run)',
            p_pending_jobs => 0
        );

        commit;
        delete from mart_dataquery_case_series
        where
                run_master_id = l_master_id
            and run_revision = l_revision;

        delete from mart_dataquery_dec_device_ll
        where
                run_master_id = l_master_id
            and run_revision = l_revision;

        delete from mart_dataquery_dec_ll
        where
                run_master_id = l_master_id
            and run_revision = l_revision;

        delete from mart_dataquery_run
        where
                run_master_id = l_master_id
            and run_revision = l_revision;

        if l_start is null
           or l_end is null then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Please make sure to populate the query form start- and stop date fields',
                p_pending_jobs => 0
            );

            commit;
            return;
        end if;                 
 
           /* select count(1) into l_otherSources
            from (select regexp_substr(l_source,'[^:]+', 1, level) s from dual 
                        connect by regexp_substr(l_source, '[^:]+', 1, level) is not null) where s > 1;*/

        select
            count(1)
        into l_halosource
        from
            (
                select
                    regexp_substr(l_source, '[^:]+', 1, level) s
                from
                    dual
                connect by
                    regexp_substr(l_source, '[^:]+', 1, level) is not null
            )
        where
            s = 1;

        select
            count(1)
        into l_salessource
        from
            (
                select
                    regexp_substr(l_source, '[^:]+', 1, level) s
                from
                    dual
                connect by
                    regexp_substr(l_source, '[^:]+', 1, level) is not null
            )
        where
            s = 0;

        begin
            select
                max(nvl(data_slice_seq_no, 0)) + 1
            into l_slice_seq_no_start
            from
                mart_dataquery_run
            where
                run_master_id = l_master_id;

        exception
            when others then
                l_slice_seq_no_start := 1; -- First run
        end;

        commit;
 
            ---------------------------------------
            -- Sales data (NOTE that we pull in sales data for the full period from start of the cumulative period)
            ---------------------------------------
        if l_salessource > 0 then
            insert into mart_dataquery_dec_ll (
                run_master_id,
                run_revision,
                product_id,
                case_latest_receipt_date,
                case_initial_receipt_date,
                source,
                case_country,
                product_name_as_coded,
                product_form,
                product_strength,
                quantity,
                exposure,
                data_slice_start,
                data_slice_end,
                data_slice_seq_no,
                nullified,
                case_number,
                signal_product_name
            )
                select
                    l_master_id,
                    l_revision,
                    product_id,
                    receipt_date,
                    receipt_date,
                    source, 
                    -- REGION, -- Not used in HALO
                    country,
                    product,
                    formulation,
                    strength,
                    pcs,
                    null, -- EXPOSURE                    
                    null,
                    null,
                    null,
                    0,
                    'SALESDATA', -- Hardcoded "case number". This ensures that sales data are always nullified in previous revisions
                    product                
 
                    -- Limit to slice / date. TAKE CARE IF UPDATING THIS SECTION. A case should always only appear in one slice of the run.
                from
                    sales_mart_dataqueryrun_dec_ll
                    left join gom_process_child data_conf on data_conf.child_id = l_master_id
                                                             and data_conf.child_revision = l_revision
                                                             and page_id = 182
                where
                    (   -- For sales data we do not care about the type of date (initial/latest - we only have one field in CPM)                                   
                     receipt_date >= l_cumulativestart
                      and receipt_date <= l_end )                                               
 
                          -- Product filter (drug name override)
                    and ( upper(product) in (
                        select
                            regexp_substr(
                                upper(data_conf.child_char255_19),
                                '[^:]+',
                                1,
                                level
                            ) as l
                        from
                            dual
                        connect by
                            regexp_substr(
                                upper(data_conf.child_char255_19),
                                '[^:]+',
                                1,
                                level
                            ) is not null
                    )
                          or data_conf.child_char255_19 is null )
 
                            /* Product filter */
                    and ( upper(product) in (
                        select
                            product
                        from
                            view_products
                        where
                            product_id in (
                                select
                                    regexp_substr(data_conf.child_char4000_1, '[^:]+', 1, level)
                                from
                                    dual
                                connect by
                                    regexp_substr(data_conf.child_char4000_1, '[^:]+', 1, level) is not null
                            )
                    )
                          or data_conf.child_char4000_1 is null );

            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Sales data loaded',
                p_pending_jobs => 0
            );

            commit;
        end if; -- End HALO Sales data source processing
 
            ---------------------------------------
            -- HALO ICSR source data
            ---------------------------------------

        if l_slice_seq_no_start is null then
            l_slice_seq_no_start := 1;
        end if;
        if l_halosource > 0 then                 
 
                -- Initialize slices for internal HALO data

            l_slice_start := l_start;
            if l_periodicity_days + l_periodicity_months > 0 then
                l_slice_end := add_months(l_start, l_periodicity_months) + l_periodicity_days - 1;
            else
                l_slice_end := l_end;
            end if;
 
                -- Generate new case serie slices 

            l_slice_seq_no := l_slice_seq_no_start;
            while
                l_slice_start is not null
                and l_slice_end is not null
                and l_slice_start <= l_end
            loop
 
 
                        -- Make sure we cut of if the periodicity goes beyound the overall configured end-date
                if l_slice_end > l_end then
                    l_slice_end := l_end;
                end if;
 
 
                        ----------------- DEVICE -------------------------------
                        --------------------------------------------------------

                begin
                    insert into mart_dataquery_dec_device_ll (
                        patient_age_group,
                        create_time,
                        source,
                        run_master_id,
                        run_revision,
                        case_master_id,
                        case_revision,
                        case_number,
                        case_source,
                        case_initial_receipt_date,
                        case_latest_receipt_date,
                        product_id,
                        product_as_reported,
                        patient_age,
                        patient_sex,
                        case_aware_date,
                        case_report_type,
                        case_incident_classification,
                        case_date_of_incident_from,
                        case_date_of_incident_to,
                        case_reference_number,
                        event_problem_code_lvl_1,
                        event_problem_code_lvl_2,
                        event_problem_code_lvl_3,
                        annex,
                        event_injury_status,
                        signal_comments,
                        data_slice_start,
                        data_slice_end,
                        data_slice_seq_no
                    )
                        select
                            m.patient_age_group,
                            m.create_time,
                            l_source            source,
                            l_master_id         run_master_id,
                            l_revision          run_revision,
                            m.master_id,
                            m.revision,
                            m.case_number,
                            m.case_source,
                            to_date(substr(m.case_initial_receipt_date, 1, 8),
                                    'YYYYMMDD') case_initial_receipt_date,
                            to_date(substr(m.case_latest_receipt_date, 1, 8),
                                    'YYYYMMDD') case_latest_receipt_date,
                            m.product_id,
                            m.product_as_reported,
                            m.patient_age,
                            m.patient_sex,
                            m.case_aware_date,
                            m.case_report_type,
                            m.case_incident_classification,
                            m.case_date_of_incident_from,
                            m.case_date_of_incident_to,
                            m.case_reference_number,
                            case
                                when m.code_level = 1 then
                                    m.event_problem_code
                                when m.code_level = 2 then
                                    (
                                        select
                                            term
                                            || ' ('
                                            || code
                                            || ')'
                                        from
                                            imdrf
                                        where
                                            code = m.parent_code
                                    )
                                when m.code_level = 3 then
                                    (
                                        select
                                            term
                                            || ' ('
                                            || code
                                            || ')'
                                        from
                                            imdrf
                                        where
                                            code = (
                                                select
                                                    parent_code
                                                from
                                                    imdrf_full
                                                where
                                                    code = m.parent_code
                                            )
                                    )
                                else
                                    null
                            end                 event_problem_code_lvl_1,
                            case
                                when m.code_level = 2 then
                                    m.event_problem_code
                                when m.code_level = 3 then
                                    (
                                        select
                                            term
                                            || ' ('
                                            || code
                                            || ')'
                                        from
                                            imdrf
                                        where
                                            code = m.parent_code
                                    )
                                else
                                    null
                            end                 event_problem_code_lvl_2,
                            case
                                when m.code_level = 3 then
                                    m.event_problem_code
                                else
                                    null
                            end                 event_problem_code_lvl_3,
                            m.annex,
                            m.event_injury_status,
                            (
                                select
                                    substr('Previous assessment: ' || signal_comments, 1, 4000)
                                from
                                    (
                                        select
                                            s.signal_comments
                                        from
                                            mart_dataquery_dec_device_ll s
                                        where
                                                s.run_master_id = l_master_id
                                            and s.product_as_reported = m.product_as_reported
                                            and s.event_problem_code_lvl_1 = m.event_problem_code
                                            and s.signal_comments is not null
                                        order by
                                            run_revision desc
                                    )
                                where
                                    rownum = 1
                            )                   signal_comments,
                            l_slice_start       data_slice_start,
                            l_slice_end         data_slice_end,
                            l_slice_seq_no      data_slice_seq_no
                        from  
                                    /* MAIN SELECT */
                            (
                                select
                                    gm.master_id                     master_id,
                                    gm.master_createtime             create_time,
                                    nvl(c.c_1_1, c.master_id)        case_number, -- master_id in lack of WWUID for device cases
                                    case
                                        when d.d_2_2a is not null then -- Age  
                                            d.d_2_2a
                                            || ' '
                                            || d.d_2_2b
                                        when d.d_2_2_1a is not null then -- Gestation period  
                                            d.d_2_2_1a
                                            || ' '
                                            || d.d_2_2_1b
                                        when d.d_2_3 is not null then -- Age group  
                                            d.d_2_3
                                    end                              patient_age,
                                    d.d_5                            patient_sex,
                                    case c.c_1_4
                                        when null then
                                            '19000101'
                                        else
                                            c.c_1_4
                                    end                              case_latest_receipt_date,
                                    mdi.mir_device_info_id           product_id,
                                    substr(mdi.product_name, 1, 255) product_as_reported,
                                    d.d_2_3                          patient_age_group,
                                    c.c_1_5                          case_initial_receipt_date,
                                    c.c_1_3                          case_source,
                                    gm.revision                      revision,
                                    mai.mfr_awareness_date           case_aware_date,
                                    mai.report_type                  case_report_type,
                                    mai.event_classification         case_incident_classification,
                                    mai.adverse_event_date_from      case_date_of_incident_from,
                                    mai.adverse_event_date_to        case_date_of_incident_to,
                                    mai.mfr_ref_num                  case_reference_number,
                                    codes.term
                                    || ' ('
                                    || codes.code
                                    || ')'                           event_problem_code,
                                    codes.code                       code,
                                    codes.code_level                 code_level,
                                    codes.annex,
                                    codes.parent_code,
                                    ei.injury_status                 event_injury_status,
                                    (
                                        select
                                            trunc(max(gi.wf_task_instance_completedtime)) /* Max used to support unlikely - but possible - scenarios where same revision workflow is completed more than once */
                                        from
                                            gom_wf_task_instance gi
                                        where
                                                gi.wf_task_processrecordid = gm.master_id
                                            and gi.process_record_revision = gm.revision
                                            and gi.wf_task_instance_completed = 1
                                            and gi.wf_task_instance_wfcomplete = 1
                                    )                                completion_date
                                from
                                    gom_process_master      gm
                                    left join mir_device_info         mdi on mdi.master_id = gm.master_id
                                                                     and mdi.revision = gm.revision
                                                -- Join to make sure we only pick up cases that have Device data (everything else join left)
                                    join mir_admin_info          mai on mai.master_id = gm.master_id
                                                               and mai.revision = gm.revision
                                    left join mir_clinical_event_info ei on ei.master_id = gm.master_id
                                                                            and ei.revision = gm.revision
                                    left join (
                                        select
                                            parent_code,
                                            code,
                                            code_level,
                                            term,
                                            annex,
                                            ei.master_id,
                                            ei.revision
                                        from
                                            mir_clinical_event_info             ei
                                            left join mir_clinical_event_info_code_choice imdrf -- This is the key information we are interested in - it will generate one row per code! (which is what we want)
                                            left join halo.imdrf                          lk_imdrf on lk_imdrf.code = imdrf.imdrf_code_choice_value
                                            on imdrf.mir_clinical_event_info_id = ei.mir_clinical_event_info_id
                                        union
                                        select
                                            parent_code,
                                            code,
                                            code_level,
                                            term,
                                            annex,
                                            pi.master_id,
                                            pi.revision
                                        from
                                            mir_patient_info             pi
                                            left join mir_patient_info_code_choice imdrf -- This is the key information we are interested in - it will generate one row per code! (which is what we want)
                                            left join halo.imdrf                   lk_imdrf on lk_imdrf.code = imdrf.mir_patient_info_choice_value
                                            on imdrf.mir_patient_info_id = pi.mir_patient_info_id
                                        union
                                        select
                                            parent_code,
                                            code,
                                            code_level,
                                            term,
                                            annex,
                                            mi.master_id,
                                            mi.revision
                                        from
                                            mir_mfr_investigation   mi
                                            left join mir_mfr_inv_code_choice imdrf -- This is the key information we are interested in - it will generate one row per code! (which is what we want)
                                            left join halo.imdrf              lk_imdrf on lk_imdrf.code = imdrf.mir_mfr_inv_code_choice_value
                                            on imdrf.mir_mfr_investigation_id = mi.mir_mfr_investigation_id
                                    )                       codes on codes.master_id = gm.master_id
                                               and codes.revision = gm.revision
                                    left join view_gom_e2br3_d        d on d.master_id = gm.master_id /* Genreric patient details - TBD if we want this (combi products?) */
                                                                    and d.revision = gm.revision
                                    left join view_gom_e2br3_c        c on c.master_id = gm.master_id /* Generic case (ICSR) details - TBD if we want this (combi products?)*/
                                                                    and c.revision = gm.revision
                                where
                                    gm.master_deactivated = 0
                            ) m
                        where 
 
                                    -- Generic page 182 filter
 
                                      -- IMDRF collection(s)  
                            m.code in (
                                select
                                    code
                                from
                                         term_level_x_collection x
                                    join gom_process_master mx on mx.master_id = x.collection_id
                                                                  and mx.revision = x.collection_revision
                                                                  and nvl(selection_type, 'I') = 'I'
                                where
                                        mx.current_revision = 1
                                    and mx.master_id in (
                                        select
                                            regexp_substr(l_deviceimdrfcolfilter, '[^:]+', 1, level)
                                        from
                                            dual
                                        connect by
                                            regexp_substr(l_deviceimdrfcolfilter, '[^:]+', 1, level) is not null
                                    )
                                union
                                select
                                    m.code
                                from
                                    dual
                                where
                                    l_deviceimdrfcolfilter is null
                            )
                            and
 
                                      -- Seriousness  
                             m.case_incident_classification in (
                                select
                                    regexp_substr(
                                        nvl(l_deviceseriousnessconfig, m.case_incident_classification),
                                        '[^:]+',
                                        1,
                                        level
                                    )
                                from
                                    dual
                                connect by
                                    regexp_substr(
                                        nvl(l_deviceseriousnessconfig, m.case_incident_classification),
                                        '[^:]+',
                                        1,
                                        level
                                    ) is not null
                            )
                            and 
 
                                      -- Date filters  
                             ( l_filterdateconfig in ( 0, 2 ) /* Initial/latest receipt date - not 100% acurate but for now we have no dedicated Device aware date filter */
                                  and m.case_aware_date >= l_slice_start
                                  and m.case_aware_date <= l_slice_end )
                            or ( l_filterdateconfig = 1 /* Completion date */
                                 and m.completion_date >= l_slice_start
                                 and m.completion_date <= l_slice_end );
 
 
                        -- Log to end users but move on              
                exception
                    when others then
                        gom_update_task_notes(
                            p_instance_id  => p_wf_task_instance_id,
                            p_flag         => 1,
                            p_notes        => 'Not able to populate Device data ('
                                       || sqlerrm
                                       || ')',
                            p_pending_jobs => 0
                        );
                end;
 
                        -- End device part ------------------------------------
 
 
                        ------------------ DRUG -------------------------------
                        -------------------------------------------------------
                insert into mart_dataquery_dec_ll (
                    patient_dob,
                    patient_age_group,
                    create_time,
                    source,
                    product_api,
                    run_master_id,
                    run_revision,
                    case_master_id,
                    case_revision,
                    case_number,
                    case_source,
                    case_initial_receipt_date,
                    case_latest_receipt_date,
                    case_study_type,
                    case_study_id,
                    case_study_eudract,
                    event_soc,
                    event_soc_code,
                    event_hlgt,
                    event_hlgt_code,
                    event_hlt,
                    event_hlt_code,
                    event_pt,
                    event_pt_code,
                    event_llt,
                    event_llt_code,
                    event_serious,
                    case_serious,
                    event_outcome,
                    case_country,
                    event_verbatim,
                    event_onset_date,
                    event_stop_date,
                    event_duration,
                    event_onset_latency,
                    event_causality_determined,
                    event_causality_reported,
                    event_causality_worstcase,
                    product_id,
                    product_as_reported,
                    event_listedness,
                    product_blinded,
                    product_blinding_status,
                    product_form,
                    product_dose_frequency,
                    product_action_taken,
                    product_route,
                    event_id,
                    event_seriousness_death,
                    event_seriousness_lt,
                    event_seriousness_hosp,
                    event_seriousness_disabling,
                    event_seriousness_congenital,
                    event_seriousness_other,
                    product_role,
                    case_classifications,
                    case_narrative,
                    patient_age,
                    patient_sex,
                    patient_subject_number,
                    product_name_as_coded,
                    event_alert_term,
                    event_always_serious_list,
                    substance_group_name,
                    is_child_case,
                    signal_comments,
                    signal_category,
                    data_slice_start,
                    data_slice_end,
                    data_slice_seq_no,
                    quantity,
                    product_strength,
                    admin_first_dose_to_event_interval_number,
                    admin_first_dose_to_event_interval_unit,
                    admin_last_dose_to_event_interval_number,
                    admin_last_dose_to_event_interval_unit,
                    event_duration_number,
                    event_duration_unit,
                    treatment_duration,
                    nullified,
                    product_group,
                    signal_product_name,
                    e2b_references,
                    case_central_receipt_date,
                    sender_comment,
                    medical_history,
                    lot_no,
                    coded_indication,
                    keywords,
                    atc_codes,
                    pregnant,
                    datasheet_listedness
                ) 
 
                        -- This part should correspond to the view VIEW_AGGR_REPORT_MASTER_ID_FILTER
                        -- PSP 10-04-2024: The filter concept should be consolidated / re-factored - the entire query could be optimized, but for the filter is directly re-used for consistent filter behaviour
						-- RAJ -- 03-Jul-2024 tunning this sql
                      --  WITH PAGE_143_FILTER AS 
                    select
                        m.patient_dob,
                        m.patient_age_group,
                        m.create_time,
                        l_halosourceid                            source,
                        substr(m.product_api, 1, 255)             product_api,
                        l_master_id                               run_master_id,
                        l_revision                                run_revision,
                        m.master_id,
                        m.revision,
                        substr(m.case_number, 1, 100),
                        m.case_source,
                        m.case_initial_receipt_date,
                        m.case_latest_receipt_date,
                        m.case_study_type,
                        m.case_study_id,
                        m.case_study_eudract,
                        nvl(m.event_soc, 'Not coded')             event_soc,
                        m.event_soc_code                          event_soc_code,
                        m.event_hlgt,
                        m.event_hlgt_code                         event_hlgt_code,
                        m.event_hlt, --SUBSTR(m."EVENT_HLT", 100) EVENT_HLT,  
                        m.event_hlt_code                          event_hlt_code,
                        substr(
                            nvl(m.event_pt, m.event_verbatim || ' (Not coded)'),
                            1,
                            100
                        )                                         event_pt,
                        m.event_pt_code,
                        m.event_llt,
                        m.event_llt_code,
                        m.event_serious                           event_serious,
                        m.case_serious                            case_serious,
                        m.event_outcome,
                        m.case_country,
                        m.event_verbatim,
                        m.event_onset_date,
                        m.event_stop_date,
                        m.event_duration,
                        m.event_onset_latency,
                        m.event_causality_determined,
                        m.event_causality_reported,
                        m.event_causality_worstcase,
                        m.product_id,
                        substr(m.product_as_reported, 1, 255)     product_as_reported,
                        m.event_listedness,
                        substr(m.product_blinded, 1, 100)         product_blinded,
                        substr(m.product_blinding_status, 1, 255) product_blinding_status,
                        substr(m.product_form, 1, 255)            product_form,
                        substr(m.product_dose_frequency, 1, 255)  product_dose_frequency,
                        substr(m.product_action_taken, 1, 255)    product_action_taken,
                        substr(m.product_route, 1, 255)           product_route,
                        m.event_id,
                        m.event_seriousness_death,
                        m.event_seriousness_lt,
                        m.event_seriousness_hosp,
                        m.event_seriousness_disabling,
                        m.event_seriousness_congenital,
                        m.event_seriousness_other,
                        substr(m.product_role, 1, 255)            product_role,
                        m.case_classifications,  
                        /* Keep out of the distinct loop */
                        -- (select h_1 from gom_e2br3_h where master_id = m."MASTER_ID" and revision = m."REVISION") "CASE_NARRATIVE",  
                        null                                      case_narrative, /* Not used, so kept out for now */
                        m.patient_age,
                        m.patient_sex,
                        substr(m.patient_subject_number, 1, 100),
                        substr(m.drug_name_override, 1, 255)      product_as_coded,
                        m.event_alert_term,
                        m.event_always_serious_term,
                        m.substance_group_name,
                        m.is_child_case,
                        (
                            select
                                substr('Previous assessment: ' || signal_comments, 1, 4000)
                            from
                                (
                                    select
                                        s.signal_comments
                                    from
                                        mart_dataquery_dec_ll s
                                    where
                                            s.signal_product_name = m.signal_product_name
                                        and s.event_pt = m.event_pt
                                        and s.case_master_id = m.master_id
                                        and signal_comments is not null
                                    order by
                                        run_master_id desc,
                                        run_revision desc,
                                        s.data_slice_seq_no desc
                                )
                            where
                                rownum = 1
                        ),
                        (
                            select
                                signal_category
                            from
                                (
                                    select
                                        s.signal_category
                                    from
                                        mart_dataquery_dec_ll s
                                    where
                                            s.signal_product_name = m.signal_product_name
                                        and s.event_pt = m.event_pt
                                        and s.case_master_id = m.master_id
                                        and signal_category is not null
                                    order by
                                        run_master_id desc,
                                        run_revision desc,
                                        s.data_slice_seq_no desc
                                )
                            where
                                rownum = 1
                        ),
                        l_slice_start,
                        l_slice_end,
                        l_slice_seq_no,
                        l_defaultquantity,
                        product_strength, /* Strength */
                        substr(admin_first_dose_to_event_interval_number, 1, 100),
                        substr(admin_first_dose_to_event_interval_unit, 1, 100),
                        substr(admin_last_dose_to_event_interval_number, 1, 100),
                        substr(admin_last_dose_to_event_interval_unit, 1, 100),
                        event_duration_number,
                        event_duration_unit,
                        g_k_4_r_treatment_duration                treatment_duration,
                        0, -- Nullified,                                        
                        product_group,
                        signal_product_name,
                        e2b_references,
                        central_receipt_date                      case_central_receipt_date,
                        h_4_company_comment                       sender_comment,
                        medical_history,
                        lot_no,
                        coded_indication,
                        keywords,
                        null, -- CURRENTLY GENERATED ON THE FLY ON PAGE 269 FOR PERFORMANCE REASONS
                        pregnant,
                        datasheet_listedness
                    from
                        (
                            select distinct
                                outermain.master_id,
                                outermain.master_createtime          create_time,
                                c_1_1_case_number                    case_number,
                                c_1_3_source                         case_source,
                                case_initial_receipt_date,
                                case_latest_receipt_date,
                                evt_ser_calculated,
                                c_5_4_study_type                     case_study_type,
                                c_5_3_study_id                       case_study_id,
                                c_5_1_r_1_eudract_no                 case_study_eudract,
                                case_ser_calculated                  case_serious,
                                case
                                    when event_soc_code is not null then
                                        e_i_2_1b_event_soc
                                    else
                                        'Not coded'
                                end                                  event_soc,
                                event_soc_code                       event_soc_code,
                                case_country                         case_country,
                                patient_age                          patient_age,
                                d_5_patient_sex                      patient_sex,
                                d_1_4_patient_subj_number            patient_subject_number,
                                d_2_1_patient_dob                    patient_dob,
                                d_2_3_patient_age_group              patient_age_group,
                                product_id                           product_id,
                                substance_preferred_name             product_api,
                                g_k_2_5_product,
                                substr(g_k_2_5_blinded, 1, 100)      product_blinded,
                                product_as_reported,
                                g_k_2_5_blinding_status              product_blinding_status,
                                g_k_4_r_9_1_drug_form                product_form,
                                g_k_4_r_product_route                product_route,
                                g_k_2_4_r_product_dose_and_freq      product_dose_frequency,
                                g_k_8_drug_action_taken              product_action_taken,
                                g_k_4_r_treatment_dates,
                                g_k_4_r_treatment_duration,
                                e_i_2_1b_event_pt                    event_pt,
                                e_i_1_2_ae_verbatim_reported         event_verbatim,
                                e_i_3_2_event_seriousness            event_serious,
                                e_i_7_event_outcome                  event_outcome,
                                e_i_4_event_onset_date               event_onset_date,
                                e_i_5_event_stop_date                event_stop_date,
                                e_i_2_1b_event_llt                   event_llt,
                                e_i_intensity,
                                g_k_9_i_event_listedness             event_listedness,
                                g_k_9_i_event_causality              event_causality_determined,
                                g_k_9_i_event_causality_reported     event_causality_reported,
                                g_k_9_i_event_causality_worst_case   event_causality_worstcase,
                                susar,
                                g_k_9_i_drug_adm_to_event_interval,
                                h_4_company_comment,
                                g_k_9_i_2_r_3_eu_causality,
                                g_k_9_i_2_r_3_eu_reported_causality,
                                g_k_9_i_2_r_3_eu_worst_causality,
                                e_i_3_2a_serious_death               event_seriousness_death,
                                e_i_3_2b_serious_lt                  event_seriousness_lt,
                                e_i_3_2c_serious_hosp                event_seriousness_hosp,
                                e_i_3_2d_serious_disabling           event_seriousness_disabling,
                                e_i_3_2e_serious_congenital_anomaly  event_seriousness_congenital,
                                e_i_3_2f_other                       event_seriousness_other,
                                event_llt_code                       event_llt_code,
                                event_pt_code                        event_pt_code,
                                outermain.revision                   revision,
                                coded_indication,
                                ae_dechallenge,
                                ae_rechallenge,
                                lot_no,
                                event_hlt_name                       event_hlt,
                                event_hlgt_name                      event_hlgt,
                                event_hlt_code,
                                event_hlgt_code,
                                pregnant,
                                medical_history,
                                event_duration                       event_duration,
                                medically_confirmed,
                                event_onset_latency                  event_onset_latency,
                                medical_history_hlt,
                                medical_history_hlgt,
                                g_k_1_product_role                   product_role,
                                classifications                      case_classifications,
                                date_of_death,
                                death_cause_reported_llt,
                                death_cause_determined_llt,
                                datasheet_listedness,
                                event_id                             event_id,
                                g_k_8_drug_action_taken_r3,
                                event_alert_term,
                                event_always_serious_term,
                                substance_group_name,
                                mpd_substance_id,
                                substance_group_id,
                                case
                                    when event_llt_code in (
                                        select
                                            c.meddra_llt_code
                                        from
                                                 gom_process_master x
                                            join meddra_x_collection c on c.collection_id = x.master_id
                                                                          and c.collection_revision = x.revision
                                        where
                                                x.current_revision = 1
                                            and nvl(master_deactivated, 0) = 0
                                            and x.master_id = l_parentchildcollectionid
                                    ) then
                                        1
                                    else
                                        0
                                end                                  is_child_case,
                                drug_name_override,
                                admin_first_dose_to_event_interval_number,
                                admin_first_dose_to_event_interval_unit,
                                admin_last_dose_to_event_interval_number,
                                admin_last_dose_to_event_interval_unit,
                                event_duration_number,
                                event_duration_unit,
                                substance_preferred_name,
                                product_group,
 
                        -- Group name used in drug frequency table - prioritize less to more specific
                                upper(nvl(substance_group_name,
                                          nvl(product_group,
                                              nvl(substance_preferred_name,
                                                  nvl(drug_name_override,
                                                      nvl(product_as_reported, 'UNK')))))) signal_product_name,
                                central_receipt_date,
                                e2b_references,
                                keywords,
                                product_strength
                            from
                                (
                                    select
                                        master_createtime,
                                        irpell.master_id,
                                        c_1_1_case_number,
                                        c_1_3_source,
                                        case_initial_receipt_date,
                                        case_latest_receipt_date,
                                        c_5_4_study_type,
                                        evt_ser_calculated,
                                        c_5_3_study_id,
                                        c_5_1_r_1_eudract_no,
                                        case_ser_calculated,
                                        e_i_2_1b_event_soc,
                                        event_soc_code,
                                        e_i_9_country,
                                        patient_age,
                                        d_5_patient_sex,
                                        d_1_4_patient_subj_number,
                                        d_2_1_patient_dob,
                                        d_2_3_patient_age_group,
                                        years_nummeric,
                                        irpell.product_id,
                                        g_k_2_5_product,
                                        g_k_2_5_blinded,
                                        product_as_reported,
                                        g_k_2_5_blinding_status,
                                        g_k_4_r_9_1_drug_form,
                                        g_k_4_r_product_route,
                                        g_k_2_4_r_product_dose_and_freq,
                                        g_k_8_drug_action_taken,
                                        g_k_4_r_treatment_dates,
                                        g_k_4_r_treatment_duration,
                                        e_i_2_1b_event_pt,
                                        e_i_1_2_ae_verbatim_reported,
                                        e_i_3_2_event_seriousness,
                                        e_i_7_event_outcome,
                                        e_i_4_event_onset_date,
                                        e_i_5_event_stop_date,
                                        e_i_2_1b_event_llt,
                                        e_i_intensity,
                                        g_k_9_i_event_listedness,
                                        g_k_9_i_event_causality,
                                        g_k_9_i_event_causality_reported,
                                        g_k_9_i_event_causality_worst_case,
                                        susar,
                                        g_k_9_i_drug_adm_to_event_interval,
                                        h_4_company_comment,
                                        g_k_9_i_2_r_3_eu_causality,
                                        g_k_9_i_2_r_3_eu_reported_causality,
                                        g_k_9_i_2_r_3_eu_worst_causality,
                                        e_i_3_2a_serious_death,
                                        e_i_3_2b_serious_lt,
                                        e_i_3_2c_serious_hosp,
                                        e_i_3_2d_serious_disabling,
                                        e_i_3_2e_serious_congenital_anomaly,
                                        e_i_3_2f_other,
                                        event_llt_code,
                                        event_pt_code,
                                        irpell.revision,
                                        coded_indication,
                                        ae_dechallenge,
                                        ae_rechallenge,
                                        lot_no,
                                        event_hlt_name,
                                        event_hlgt_name,
                                        event_hlt_code,
                                        event_hlgt_code,
                                        narrative,
                                        pregnant,
                                        medical_history,
                                        event_duration,
                                        medically_confirmed,
                                        event_onset_latency,
                                        medical_history_hlt,
                                        medical_history_hlgt,
                                        g_k_1_product_role,
                                        classifications,
                                        date_of_death,
                                        death_cause_reported_llt,
                                        death_cause_determined_llt,
                                        datasheet_listedness,
                                        irpell.event_id,
                                        g_k_8_drug_action_taken_r3,
                                        event_alert_term,
                                        event_always_serious_term,
                                        substance_preferred_name,
                                        substance_group_name,
                                        mpd_substance_id,
                                        substance_group_id,
                                        product_group,
                                        drug_name_override,
                                        d_2_2a,
                                        d_2_2b,
                                        irpell.prod_id,
                                        admin_first_dose_to_event_interval_number,
                                        admin_first_dose_to_event_interval_unit,
                                        admin_last_dose_to_event_interval_number,
                                        admin_last_dose_to_event_interval_unit,
                                        event_duration_number,
                                        event_duration_unit,
                                        central_receipt_date,
                                        case_country,
                                        e2b_references,
                                        keywords,
                                        completion_date,
                                        product_strength
                                    from
                                             halo.icsr_rep_prod_event_lst irpell
                                        join table ( halo.func_report_list_criteria(to_number(l_master_id)) ) p on ( p.master_id = irpell.master_id
                                                                                                                     and p.revision = irpell.revision
                                                                                                                     and p.product_id = irpell.prod_id
                                                                                                                     and p.event_id = irpell.event_id
                                                                                                                     )
                                ) outermain 
 
                              -- Generic page 182 filter
                            where
                                ( l_filterdateconfig = 0 /* Initial receipt date */
                                  and outermain.case_initial_receipt_date >= l_slice_start
                                  and outermain.case_initial_receipt_date <= l_slice_end )
                                or ( l_filterdateconfig = 2 /* Initial receipt date */
                                     and outermain.case_latest_receipt_date >= l_slice_start
                                     and outermain.case_latest_receipt_date <= l_slice_end )
                                or ( l_filterdateconfig = 1 /* Completion date */
                                     and completion_date >= l_slice_start
                                     and completion_date <= l_slice_end )
                        ) m; 
 
                    -- Next slice..
                if l_slice_start >= l_end then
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
                commit;
            end loop;

        end if; -- End HALO source processing
 
 
            -----------------------------------
            -- Kick off external data retrieval for each external data source selected
            -----------------------------------
        begin
            if l_othersources > 0 then  /* Non-HALO sources are selected */
 
                    -- Call the external source automation instead (openfda / evdas / vigibase)
                for r in (
                    select
                        s,
                        decode(s, '2', 'openfda', '3', 'evdas',
                               '4', 'maude', '5', 'vigibase', 'Unknown source') as label
                    from
                        (
                            select
                                regexp_substr(l_source, '[^:]+', 1, level) s
                            from
                                dual
                            connect by
                                regexp_substr(l_source, '[^:]+', 1, level) is not null
                        )
                    where
                        s > 1
                ) loop
                    gom_signal_from_ext_src(p_wf_task_instance_id, r.s, l_extstatus);
                    gom_update_task_notes(
                        p_instance_id  => p_wf_task_instance_id,
                        p_flag         => 1,
                        p_notes        => 'Awaiting results from source (Type: '
                                   || r.label
                                   || ')',
                        p_pending_jobs => 0
                    );

                    commit;
                end loop;

            end if;
        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Failed to get external data sources',
                    p_pending_jobs => 0
                );

                commit;
        end;

    end if; -- End initial run logic
 
    -- First iteration done (HALO data generated)
    insert into gom_master_metadata (
        master_id,
        master_revision,
        dataelement_name,
        dataelement_value
    ) values ( l_master_id,
               l_revision,
               'GOM_DATAQUERY_POPULATE_DEC_LL',
               to_clob(p_wf_task_instance_id) );
 
    -- Explicit commit - store progress so far as the next part is async.
    commit;
 
    -----------------------------------------------------------------------------
    -- Not running first time - check if external jobs are pending
    -----------------------------------------------------------------------------

    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 1,
        p_notes        => 'Initial part complete',
        p_pending_jobs => 0
    );

    commit;
    begin
        if l_othersources > 0 then  /* Non-HALO sources are selected */

            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Non-HALO sources available..',
                p_pending_jobs => 0
            );
 
            -- Call the external source automation instead (openfda / evdas / vigibase)
            l_pending := 0; -- Reset pending flag
            for r in (
                select
                    s,
                    decode(s, '2', 'openfda', '3', 'evdas',
                           '4', 'maude', '5', 'vigibase', 'Unknown source') as label
                from
                    (
                        select
                            regexp_substr(l_source, '[^:]+', 1, level) s
                        from
                            dual
                        connect by
                            regexp_substr(l_source, '[^:]+', 1, level) is not null
                    )
                where
                    s != 1
            ) loop
                gom_signal_from_ext_src(p_wf_task_instance_id, r.s, l_extstatus);
                if l_extstatus = 0 then
                    l_pending := 1;
                    gom_update_task_notes(
                        p_instance_id  => p_wf_task_instance_id,
                        p_flag         => 1,
                        p_notes        => 'Pending data for ' || r.label,
                        p_pending_jobs => 0
                    );

                    commit;
                end if; -- Still waiting for at least one external job   

                commit;
            end loop;

        end if;
    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to get external data sources',
                p_pending_jobs => 0
            );

            commit;
    end;

    if l_pending = 1 then 
        /* NOTE: Here we deliberately clear the flag - we want to job to come back later and run again  */
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 0,
            p_notes        => 'Pending external results..',
            p_pending_jobs => 0
        );

        commit;
        return; -- Not yet done - still pending for an external source
    end if;

    commit;
 
 
    -------------------------
    -- Populate slice details on external data and sales data (Note - completion date logic not supported here, only intial / latest rec. date)
    -------------------------
 
    -- Reset
    l_slice_start := null;
    l_slice_end := null;
    l_slice_seq_no := l_slice_seq_no_start;
    if l_slice_seq_no is null then
        l_slice_seq_no := 1;
    end if;
 
    -- Initialize slices for external data and sales data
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
    loop
        if l_slice_end > l_end then
            l_slice_end := l_end;
        end if;
        update mart_dataquery_dec_ll
        set
            data_slice_start = l_slice_start,
            data_slice_end = l_slice_end,
            data_slice_seq_no = l_slice_seq_no
        where
                run_master_id = l_master_id
            and run_revision = l_revision
            and data_slice_seq_no is null
            and ( ( l_filterdateconfig = 0 /* Initial receipt date */
                    and case_initial_receipt_date >= l_slice_start
                    and case_initial_receipt_date <= l_slice_end )
                  or ( l_filterdateconfig = 2 /* Initial receipt date */
                       and case_latest_receipt_date >= l_slice_start
                       and case_latest_receipt_date <= l_slice_end ) );
 
        -- Make sure we cut of if the periodicity goes beyound the overall configured end-date
        if l_slice_end > l_end then
            l_slice_end := l_end;
        end if;
 
        -- Next slice..

        if l_slice_start >= l_end then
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
        commit;
    end loop;

    select
        count(1)
    into l_count
    from
        mart_dataquery_dec_ll
    where
            run_master_id = l_master_id
        and run_revision = l_revision;

    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 1,
        p_notes        => 'LL count: ' || l_count,
        p_pending_jobs => 0
    );

    commit;
 
     -- Add llt to rows not MedDRA coded. Note, this slows down ext. source load as these will come un-coded and all needs to go through this process.
    if l_meddracodeextsources = 1 then
        update mart_dataquery_dec_ll
        set
            event_llt = (
                select
                    llt_code
                from
                    meddra_full
                where
                        primary_soc_flag = 1
                    and meddra_version = l_meddraversion
                    and language_code = 'EN'
                    and upper(event_pt) = upper(pt_name)
                    and rownum = 1
            ) /* No auto/clever coding - just pick first primary match */
        where
                run_master_id = l_master_id
            and run_revision = l_revision
            and event_llt_code is null
            and event_pt is not null;

    end if;   
 
    -- Build case series
  --  insert into MART_DATAQUERY_CASE_SERIES
  --  (RUN_MASTER_ID, RUN_REVISION, CASE_MASTER_ID, CASE_REVISION, COMMENTS, CATEGORY, SOURCE_SYSTEM_REF)
  --  SELECT DISTINCT l_master_id, l_revision, MASTER_ID, REVISION, NULL, NULL, NULL 
  --  FROM VIEW_AGGR_REPORT_MASTER_ID_FILTER; 

    commit;
 
    -- Add primary SOC to rows not having the full meddra hierachy
    update mart_dataquery_dec_ll
    set
        event_soc = (
            select
                soc_name
            from
                meddra_full
            where
                    primary_soc_flag = 1
                and meddra_version = l_meddraversion
                and language_code = 'EN'
                and llt_code = event_llt_code
        ),
        event_soc_code = (
            select
                soc_code
            from
                meddra_full
            where
                    primary_soc_flag = 1
                and meddra_version = l_meddraversion
                and language_code = 'EN'
                and llt_code = event_llt_code
        ),
        event_hlgt = (
            select
                hlgt_name
            from
                meddra_full
            where
                    primary_soc_flag = 1
                and meddra_version = l_meddraversion
                and language_code = 'EN'
                and llt_code = event_llt_code
        ),
        event_hlt = (
            select
                hlgt_code
            from
                meddra_full
            where
                    primary_soc_flag = 1
                and meddra_version = l_meddraversion
                and language_code = 'EN'
                and llt_code = event_llt_code
        ),
        event_hlt_code = (
            select
                hlt_code
            from
                meddra_full
            where
                    primary_soc_flag = 1
                and meddra_version = l_meddraversion
                and language_code = 'EN'
                and llt_code = event_llt_code
        ),
        event_pt = (
            select
                pt_name
            from
                meddra_full
            where
                    primary_soc_flag = 1
                and meddra_version = l_meddraversion
                and language_code = 'EN'
                and llt_code = event_llt_code
        ),
        event_pt_code = (
            select
                pt_code
            from
                meddra_full
            where
                    primary_soc_flag = 1
                and meddra_version = l_meddraversion
                and language_code = 'EN'
                and llt_code = event_llt_code
        )
    where
            run_master_id = l_master_id
        and run_revision = l_revision
        and event_llt_code is not null
        and event_soc_code is null;
 
   -- Nullify cases that are replaced in later revisions / slices
    update mart_dataquery_dec_ll m
    set
        m.nullified = 1
    where
            m.nullified = 0
        and m.run_master_id = l_master_id
        and m.case_number in (
            select
                ml.case_number
            from
                mart_dataquery_dec_ll ml
            where
                    run_master_id = l_master_id
                and ml.data_slice_seq_no > m.data_slice_seq_no
        );     
     
     -- Default quantity column (if blank)
    update mart_dataquery_dec_ll
    set
        quantity = l_defaultquantity
    where
            run_master_id = l_master_id
        and run_revision = l_revision
        and quantity is null;    
 
     -- Calculate the product name used for signal detection for external sources
    update mart_dataquery_dec_ll
    set
        signal_product_name = upper(nvl(substance_group_name,
                                        nvl(product_group,
                                            nvl(substance_group_name,
                                                nvl(product_as_reported, 'UNK')))))
    where
            run_master_id = l_master_id
        and run_revision = l_revision
        and signal_product_name is null;   
 
   ----------------------------------------------------------------------------- 
   -- All done  
   -----------------------------------------------------------------------------
       
 
 
   -- Update the workflow history 
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 1,
        p_notes        => 'Line lists updated ' || to_char(current_date, 'DD-MON-YYYY HH24:MI:SS'),
        p_pending_jobs => 0
    );

    commit;
    gom_dataquery_populate_dec_drug_freq(p_wf_task_instance_id);
 
    -- Complete workflow step
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Failed to update line listing for master_id '
                       || l_master_id
                       || ' Rev. '
                       || l_revision
                       || ' ('
                       || sqlerrm
                       || '. '
                       || dbms_utility.format_error_backtrace()
                       || ')',
            p_pending_jobs => 0
        );

        commit;
end;
/


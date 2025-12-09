-- liquibase formatted sql
-- changeset HALO:1764246562027 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\sdb_get_submission_status.sql
-- sqlcl_snapshot src/database/halo/procedures/sdb_get_submission_status.sql:null:fb3604065ec94dbd1669244e579a9211c16ee5ca:create

create or replace procedure halo.sdb_get_submission_status is
   ------------------------------------------------
   -- Purpose:            This procedure provides the automation / bot logic for transfer of Submission status from the SDB integration including creation of new Submission records.
   -- Input/Output:       N/A - The procedure must be triggered by an external method (e.g. a database job)
   -- Version:            2.0
   -- Changes:            1.0, 2018-12-13, Created (PSP)
   --                     2.0, 2019-06-23, Security context call updated to use System configuration (PSP)
   --                     3.0, 2019-11-02, Updated to align with HALO 2.1 updates (see HALO 2.1 URS and system specification change logs for details)
   --                     4.0, 2020-05-16, PSP Updated to align with HALO 2.2 updates (see HALO 2.2 URS and system specification change logs for details)
   --                     5.0, PSP, Updated to ignore disabled workflow tasks (HALO 2.2  (Testdefect-24242))
   --                     6.0, PSP, 15-JUN-2020, CS Change requests - (CSSERVICE-24576, HALO Patch 2.2.4), minor bug fix to support multiple submissions handled simultaneously
   --                     7.0, PSP, 15-11-2020, Updated to align with HALO 2.3 updates
   --                     8.0, PSP, 01-08-2021 PSP, Updated to support additional fields (HALO 3.0.1) JIRA HAL-6
   --                     9.0, PSP, 15-10-2021 PSP, Updated to enable retrieval of submission attributes from the ICSR record (based on the Event- and product details received from Argus)  JIRA HAL-163
   --                     10.0, PSP, 15-08-2022 PSP, Backported code to populate HALO 4 related items on the submission details form (ICSR last receipt date, product-, license-, and auth ID)
   --                     10.1, PSP, 29-08-2022 PSP, Added local listedness datasheet lookup
   --                     11.0, PSP, 31-08-2022, Updated to pull data from the lastest ICSR revision where the last receipt date is =< than the submission date https://insife.atlassian.net/browse/HLP-2078
   --                     12.0, PSP, 05-01-2023, Updated to lookup product_id from mpd_mp (HALO 4) https://insife.atlassian.net/browse/HLP-3349
   --                     13.0, PSP, 02-02-2023: Added p_icsr_revision https://insife.atlassian.net/browse/HLP-3336
   --                     14.0, SB, 19-06-2023:  HLP-3370, Get the relevant ICSR revision (latest, not after the submission date) changed from source_system_ref = to_char(sub_rec.CASE_ID) to (source_system_ref = to_char(sub_rec.CASE_ID) or source_system_ref = sub_rec.SDBNUMBER)
   ------------------------------------------------
    v_wf_id               gom_wf.wf_id%type;
    v_wf_task_instance_id gom_wf_task_instance.wf_task_instance_id%type;
    v_submissionid        gom_process_master.master_id%type;
    v_revision            gom_process_master.revision%type := 1;                                                                                              -- Always start a new submission revision
    v_territory           gom_process_master_x_territory.gxt_territory_id%type;
    v_orgentity           gom_process_master.master_orgentity_id%type;
    v_created             gom_process_master.master_createtime%type;
    v_procallocated       number := 3;                                                                                                                                        -- Submissions process ID
    v_current_task_id     gom_wf_tasks.wf_task_id%type;
    v_new_task_id         gom_wf_tasks.wf_task_id%type;
    v_default_task_id     gom_wf_tasks.wf_task_id%type;
    v_count               number;
    v_halo_reg_req_id     number;
    v_rule                varchar2(200);
    v_instance_id         number;
    v_new_instance_id     number;
    v_form                number;
    v_argussubmissiontype varchar2(255);
    v_master_user_id      gom_process_master.master_user_id%type;
    v_study_name          gom_process_master.master_title%type;
    v_investigator        gom_users.user_login_id%type;
    v_product_id          number;
    v_product_seq_id      number;
    v_event_seq_id        number;
    v_listed              number;
    v_related             number;
    v_complaint_code      varchar2(255);
    v_c11                 gom_e2br3_c.c_1_1%type;
    v_coi                 number;
    v_criteria            varchar2(20);
    v_serious             number;
    v_lt                  number;
    v_death               number;
    vllt                  number;
    v_submit_date         date;
    v_latestreceiptdate   date;
    v_license_id          number;
    v_license_auth_num    varchar2(500);
    v_icsr_revision       number;
    v_icsr_master_id      number;
    v_error_location      varchar2(500);
    v_aware_date          date;
    type v_cur_investigators is ref cursor;
    v_investigators       v_cur_investigators;
    cursor subm_data is
    select
        id,
        submitdate,
        regreptrule,
        country,
        destination,
        duedate,
        submissiontype,
        regreportid,
        reportstatus,
        sdbnumber,
        processed,
        reportform,
        submissionversion,
        product,
        eventllt,
        case_id,
        aware_date,
        nullifyammend
    from
        sdb_submission_data
    where
        processed is null
        and entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
    order by
        id asc;

begin
    v_error_location := 'Initiating process..';
   -- Set security context
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    for sub_rec in subm_data loop
      -- CS Change requests - (CSSERVICE-24576) - reset parameters
        v_wf_id := null;
        v_wf_task_instance_id := null;
        v_submissionid := null;
        v_territory := null;
        v_orgentity := null;
        v_created := null;
        v_current_task_id := null;
        v_new_task_id := null;
        v_default_task_id := null;
        v_count := null;
        v_halo_reg_req_id := null;
        v_rule := null;
        v_instance_id := null;
        v_new_instance_id := null;
        v_form := null;
        v_argussubmissiontype := null;
        v_master_user_id := null;
        v_study_name := null;
        v_investigator := null;
        v_product_id := null;
        v_related := null;
        v_listed := null;
        v_complaint_code := null;
        v_c11 := null;
        v_coi := null;
        v_criteria := null;
        v_serious := null;
        v_lt := null;
        v_death := null;
        vllt := null;
        v_submit_date := null;
        v_icsr_revision := null;
        v_icsr_master_id := null;
        v_aware_date := null;
        v_error_location := 'Initiating process for Submission ID record ' || sub_rec.id;
      -- Write to log file
        halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 2,
                                 'INFO: SDB_GET_SUBMISSION_STATUS Processing Submission data: "ID": '
                                 || sub_rec.id
                                 || ', SubmitDate":"'
                                 || sub_rec.submitdate
                                 || '",RegReptRule":"'
                                 || sub_rec.regreptrule
                                 || '",Country":"'
                                 || sub_rec.country
                                 || '","Destination":"'
                                 || sub_rec.destination
                                 || '","Duedate":"'
                                 || sub_rec.duedate
                                 || '","Submissiontype":"'
                                 || sub_rec.submissiontype
                                 || '","RegReportId":"'
                                 || sub_rec.regreportid
                                 || '","ReportStatus":"'
                                 || sub_rec.reportstatus
                                 || '","SDBNumber":"'
                                 || sub_rec.sdbnumber
                                 || '"');

        if sub_rec.submitdate is not null then
            v_submit_date := to_date ( sub_rec.submitdate, 'YYYYMMDD' );
        end if;

        if sub_rec.aware_date is not null then
            v_aware_date := to_date ( sub_rec.aware_date, 'YYYYMMDD' );
        end if;

      -- Get country
        begin
            select
                territory_id
            into v_territory
            from
                view_territories
            where
                upper(iso2char) = upper(sub_rec.country);

        exception
            when others then
                v_territory := null;
        end;

      -- Get the relevant ICSR revision (latest, not after the submission date)
        v_error_location := 'Get master ID and revision for ICSR for submission record ID ' || sub_rec.id;
        begin
            select
                max(c.revision),
                c.master_id
            into
                v_icsr_revision,
                v_icsr_master_id
            from
                     gom_e2br3_c c
                join gom_process_master gm on gm.master_id = c.master_id
                                              and gm.revision = c.revision
                                              and nvl(gm.master_deactivated, 0) = 0
            where
                ( source_system_ref = to_char(sub_rec.case_id)
                  or source_system_ref = sub_rec.sdbnumber )
                and to_date(c.c_1_5, 'YYYYMMDD') <= v_submit_date
            group by
                c.master_id;

        exception
            when no_data_found then
                begin
                    v_error_location := 'Get alternate master ID and revision for ICSR for case ID '
                                        || sub_rec.case_id
                                        || ' and submission record ID '
                                        || sub_rec.id;

               -- Get current ICSR revision
                    select
                        m.revision,
                        c.master_id
                    into
                        v_icsr_revision,
                        v_icsr_master_id
                    from
                             gom_process_master m
                        join gom_e2br3_c c on c.master_id = m.master_id
                                              and c.revision = m.revision
                    where
                            nvl(m.master_deactivated, 0) = 0
                        and ( m.source_system_ref = to_char(sub_rec.case_id)
                              or m.source_system_ref = sub_rec.sdbnumber )
                        and m.current_revision = 1;

                exception
                    when others then
                        halo_db_logger.write_log('Submissions',
                                                 'HALO',
                                                 null,
                                                 'SDB_GET_SUBMISSION_STATUS',
                                                 4,
                                                 'SDB_GET_SUBMISSION_STATUS: Continuing as: ('
                                                 || v_error_location
                                                 || ') failed with error: '
                                                 || substr(sqlerrm, 1, 2000));

                        continue;
                end;
        end;

        v_error_location := 'Get core ICSR attributes for submission record ID ' || sub_rec.id;

      -- Get ICSR link and potential study ID
        begin
            select
                c.c_5_3,
                c.c_1_7,
                nvl(v_aware_date, to_date(c.c_1_5, 'YYYYMMDD'))                                                                 -- Take aware date from sender if available - otherwise take from HALO
            into
                v_study_name,
                v_criteria,
                v_latestreceiptdate
            from
                     gom_e2br3_c c
                join gom_process_master gm on gm.master_id = c.master_id
                                              and gm.revision = c.revision
            where
                    gm.master_id = v_icsr_master_id
                and gm.revision = v_icsr_revision;

        exception
            when no_data_found then
                halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 2,
                                         'INFO: SDB_GET_SUBMISSION_STATUS Submission record processing: No HALO ICSR found for '
                                         || sub_rec.sdbnumber
                                         || '.');

                continue;
        end;

        v_error_location := 'Get internal product details for submission record ID ' || sub_rec.id;

      -- Get internal product IDs
        begin
            select
                mp.master_id,
                id
            into
                v_product_id,
                v_product_seq_id
            from
                     gom_e2br3_g_k g
                join gom_process_master gm on gm.master_id = g.master_id
                                              and gm.revision = g.revision
                join map_reported_term  m on g.map_reported_term_id = m.map_reported_term_id
                join mpd_pi_link_mp     l on m.mpd_pi_id = l.mpd_pi_id
                join mpd_mp             mp on mp.mpd_mp_id = l.mpd_mp_id
                join gom_process_master p on p.current_revision = 1
                                             and nvl(p.master_deactivated, 0) = 0
                                             and p.master_id = mp.master_id
                                             and p.revision = mp.revision
                                             and p.master_wf_id = 721 -- Company product workflow only
            where
                ( lower(g.g_k_2_2) = lower(sub_rec.product)
                  or lower(sub_rec.product) = lower(p.master_title) )
                and gm.revision = v_icsr_revision
                and nvl(gm.master_deactivated, 0) = 0
                and gm.master_id = v_icsr_master_id
                and rownum = 1;                                                                                                           -- If multiple identical products are available, we pick the first

         -- Get internal product device problem codes
            begin
                select
                    b_4_k_20_fda_19_1b
                into v_complaint_code
                from
                         gom_e2bfda_b_4_k_20_fda_19_r g
                    join gom_process_master gm on gm.master_id = g.master_id
                                                  and gm.revision = g.revision
                where
                        g.id = v_product_seq_id
                    and gm.revision = v_icsr_revision
                    and nvl(gm.master_deactivated, 0) = 0
                    and gm.master_id = v_icsr_master_id
                    and b_4_k_20_fda_19_1a = '01' -- Device problem codes only
                    and rownum = 1; -- If multiple device codes are available, we pick the first
            exception
                when no_data_found then
                    v_complaint_code := null;
            end;

        exception
            when no_data_found then
                v_product_id := null;
                v_product_seq_id := null;
        end;

      -- Get internal License ID
        begin
            select
                max(m.master_id)
            into v_license_id
            from
                     gom_process_master m
                join mpd_mp_license                    t on t.master_id = m.master_id
                                         and t.revision = m.revision
                                         and t.auth_country_code = upper(sub_rec.country)
                join gom_process_master_linked_records l on l.master_id = v_product_id
                                                            and l.linked_master_id = m.master_id
            where
                    m.current_revision = 1
                and nvl(m.master_deactivated, 0) = 0
                and m.master_wf_id = 801;                                                                                       -- Licenses
        exception
            when others then
                null;                                                                                                                                              -- No license found - leave blank in HALO
        end;

      -- Get internal License Auth. no
        if v_license_id is not null then
            begin
                select
                    license_number
                into v_license_auth_num
                from
                    view_gom_license m
                where
                    m.master_id = v_license_id;

            exception
                when others then
                    null;                                                                                                                                     -- No license auth. found - leave blank in HALO
            end;
        end if;

        v_error_location := 'Get event IDs for submission record ID ' || sub_rec.id;

      -- Get internal event ID
        begin
            select
                id,
                case
                    when e.e_i_3_2a = 'true'
                         or e.e_i_3_2b = 'true'
                         or e.e_i_3_2c = 'true'
                         or e.e_i_3_2d = 'true'
                         or e.e_i_3_2e = 'true'
                         or e.e_i_3_2f = 'true' then
                        1
                    else
                        null
                end,
                case
                    when e.e_i_3_2a = 'true' then
                        1
                    else
                        null
                end,
                case
                    when e.e_i_3_2b = 'true' then
                        1
                    else
                        null
                end,
                (
                    select
                        territory_id
                    from
                        view_territories
                    where
                        iso2char = e.e_i_9
                ),
                e_i_2_1b
            into
                v_event_seq_id,
                v_serious,
                v_lt,
                v_death,
                v_coi,
                vllt
            from
                     gom_e2br3_e e
                join gom_process_master gm on gm.master_id = e.master_id
                                              and gm.revision = e.revision
            where  -- Event is provided
                ( e.e_i_2_1b = sub_rec.eventllt
                  or      -- Event is not provided - take the primary event based on sortorder
                   ( sub_rec.eventllt is null
                       and ( nvl(e.sort_order, -1) = (
                    select
                        min(e_prim.sort_order)
                    from
                        gom_e2br3_e e_prim
                    where
                            e_prim.master_id = gm.master_id
                        and e_prim.revision = gm.revision
                ) ) ) )
                and gm.revision = v_icsr_revision
                and nvl(gm.master_deactivated, 0) = 0
                and gm.master_id = v_icsr_master_id
                and rownum = 1;                                                                                                             -- If multiple identical events are available, we pick the first
        exception
            when no_data_found then
                v_event_seq_id := null;
        end;

        v_error_location := 'Get causality ICSR for submission record ID ' || sub_rec.id;

      -- Get causality from HALO if not provided in the API
        if v_related is null then
            begin
                select
                    decode(g_k_9_i_2_r_3_eu, 1, 1, 2, 0)
                into v_related
                from
                         view_gom_e2br3_g_k_9_i i
                    join gom_process_master gm on gm.master_id = i.master_id
                                                  and gm.revision = i.revision
                where
                        gm.revision = v_icsr_revision
                    and nvl(gm.master_deactivated, 0) = 0
                    and gm.master_id = v_icsr_master_id
                    and product_id = v_product_seq_id
                    and event_id = v_event_seq_id
                    and as_determined = 1
                    and rownum = 1;                                                                                                                           -- If multiple are available, we pick the first
            exception
                when no_data_found then
                    v_related := null;
            end;
        end if;

        v_error_location := 'Get listedness ICSR for submission record ID ' || sub_rec.id;

      -- Attempt to get local listedness (if not, case level is pulled below)
        if v_listed is null then
            begin
                select
                    el.assessment
                into v_listed
                from
                    gom_event_listedness el                                                                                                               -- Local listedness assessments (per datasheet)
                where
                        el.product_id = v_product_seq_id
                    and el.event_id = v_event_seq_id
                    and el.master_id = v_icsr_master_id
                    and el.datasheet_name = (
                        select
                            lv_charval1
                        from
                            gom_lv
                        where
                                lv_refid = 910
                            and lv_numval2 = v_territory
                    )                                                               -- find datasheet for the current country only
                    and el.revision = v_icsr_revision
                    and rownum = 1;                                                                                   -- If multiple datasheets match the country (not a normal scenario) then pick the first
            exception
                when no_data_found then
                    v_listed := null;
            end;
        end if;

      -- Get listedness from HALO case level if not provided in the API
        if v_listed is null then
            begin
                select
                    (
                        select
                            lv_numval1
                        from
                            gom_lv
                        where
                                lv_refid = 520
                            and lv_charval1 = g_k_9_i_2_r_listedness
                    )
                into v_listed
                from
                         view_gom_e2br3_g_k_9_i i
                    join gom_process_master gm on gm.master_id = i.master_id
                                                  and gm.revision = i.revision
                where
                        gm.revision = v_icsr_revision
                    and nvl(gm.master_deactivated, 0) = 0
                    and gm.master_id = v_icsr_master_id
                    and product_id = v_product_seq_id
                    and event_id = v_event_seq_id
                    and as_determined = 1
                    and rownum = 1;                                                                                                                           -- If multiple are available, we pick the first
            exception
                when no_data_found then
                    v_listed := null;
            end;
        end if;

        v_error_location := 'Get C_1_1 for submission record ID ' || sub_rec.id;

      -- Get C11
        select
            c_1_1
        into v_c11
        from
                 gom_e2br3_c c
            join gom_process_master gm on gm.master_id = c.master_id
                                          and gm.revision = c.revision
        where
                gm.revision = v_icsr_revision
            and nvl(gm.master_deactivated, 0) = 0
            and gm.master_id = v_icsr_master_id;

      -- Switch here to block for import of submissions if a parent ICSR record does not exist.
        v_error_location := 'Initiate creation of submission for submission record ID ' || sub_rec.id;
        v_argussubmissiontype := gom_get_common_profile_value('HALO-Argus Integration Mappings - Transmission method', sub_rec.submissiontype
        );
        begin
            if v_argussubmissiontype = 'Automatic' then
                v_wf_id := gom_get_common_profile_value('HALO-Argus Integration Config - Submission', 'Automatic workflow ID');
            else
                v_wf_id := gom_get_common_profile_value('HALO-Argus Integration Config - Submission', 'Manual workflow ID');
            end if;
        exception
            when others then
                halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 4,
                                         'ERROR: SDB_GET_SUBMISSION_STATUS - Unable to get worfklow ID for submission type '
                                         || v_argussubmissiontype
                                         || '. Please make sure that the system configurations parameters for HALO-Argus Integration Config - Submission are populated.'
                                         );
        end;

      -- Scheduling information
        if sub_rec.regreptrule = '' then
            v_rule := 'Manually scheduled';
        else
            v_rule := sub_rec.regreptrule;
        end if;

      -- Get HALO internal IDs
        begin
            select
                lv_numval1
            into v_form
            from
                gom_lv
            where
                    lv_numval2 = v_wf_id
                and lv_refid = 10
                and lv_charval1 = gom_get_common_profile_value('HALO-Argus Integration Mappings - ICSR format (Argus to HALO)', sub_rec.reportform
                );

        exception
            when no_data_found then
                halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 2,
                                         'INFO: SDB_GET_SUBMISSION_STATUS Submission record processing: Could not find report form for: '
                                         || sub_rec.reportform
                                         || '.');
        end;

        begin
            v_orgentity := null;
            select
                orgentity_id
            into v_orgentity
            from
                view_rep_destinations
            where
                orgentity = sub_rec.destination;

        exception
            when no_data_found then
                halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 4,
                                         'ERROR: SDB_GET_SUBMISSION_STATUS - Submission record processing: Could not find unique partner / autority for destination: '
                                         || sub_rec.destination
                                         || '.');
        end;

        begin
            v_halo_reg_req_id := null;
            select
                max(regreq_id)
            into v_halo_reg_req_id
            from
                sdb_x_gom_regreq
            where
                nvl(argus_reg_rep_name, -1) = sub_rec.regreptrule;

        exception
            when no_data_found then
                null;
        end;

      -- Get first (default) workflow task
        begin
            v_default_task_id := gom_get_first_wf_task_id(v_wf_id);
        exception
            when no_data_found then
                halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 4,
                                         'ERROR: SDB_GET_SUBMISSION_STATUS - Submission record processing: No default workflow task found for wf_id ' || v_wf_id
                                         );
        end;

      -- Create new submission and task records in HALO if there is no existing submission record
        select
            count(process_record_id)
        into v_count
        from
            sdb_submission_data
        where
                regreportid = sub_rec.regreportid
            and process_record_id is not null;

        if v_count > 0 then
            halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 2,
                                     'INFO: SDB_GET_SUBMISSION_STATUS - Updating existing submission. Reg. report ID ' || sub_rec.regreportid
                                     );

            begin
            -- Get submission ID from existing record - An SDB record can only be linked to one HALO ICSR
                begin
                    select
                        max(process_record_id)
                    into v_submissionid
                    from
                        sdb_submission_data
                    where
                        regreportid = sub_rec.regreportid;

                exception
                    when no_data_found then                                                                                                                            -- No HALO case is linked to this ICSR
                        halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 4,
                                                 'ERROR: in Submission record processing: No process record found for  '
                                                 || sub_rec.regreportid
                                                 || '.');
                end;

            -- Update logic
            -- Delete
                if gom_get_common_profile_value('HALO-Argus Integration Mappings - Submission state name', sub_rec.reportstatus) = 'Deleted'
                then
               -- Nullify submission record(s)
                    update gom_process_master
                    set
                        master_deactivated = 1,
                        master_notes = master_notes
                                       || chr(13)
                                       || sysdate
                                       || ' SYSTEM: '
                                       || chr(13)
                                       || 'Submission deleted in Argus'
                                       || chr(13)
                    where
                        ( source_system_ref = sub_rec.regreportid
                          or master_url = sub_rec.regreportid )
                        and master_wf_id in (
                            select
                                wf_id
                            from
                                gom_wf
                            where
                                wf_coreprocess = 3
                        )
                        and current_revision = 1;

                    gom_wf_instance_allcomplete(
                        gom_wf_current_task_inst_id(v_submissionid),
                        sysdate,
                        sysdate
                    );
                    halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 2,
                                             'INFO: SDB_GET_SUBMISSION_STATUS - Submissions nullified (deleted in Argus) - Reg report ID: ' || sub_rec.regreportid
                                             );

                else
               -- Update
                    gom_newsubmission(
                        p_territory             => v_territory,
                        p_duedate               => to_timestamp(sub_rec.duedate, 'yyyymmdd'),
                        p_created               => systimestamp,
                        p_lastchanged           => systimestamp,
                        p_regreportid           => sub_rec.regreportid,
                        p_sdbicsrid             => sub_rec.sdbnumber,
                        p_sdbrulename           => 'Scheduled in Safety Database (Rule: '
                                         || nvl(v_rule, 'Manually scheduled')
                                         || ', Case: '
                                         || sub_rec.sdbnumber
                                         || ', Submission Type: '
                                         || sub_rec.submissiontype
                                         || ')',
                        p_submissionreqrecordid => v_halo_reg_req_id,
                        p_orgentity_dest        => v_orgentity,
                        p_master_orgentity_id   => gom_user_orgentity(v_investigator),
                        p_submission_id         => v_submissionid,
                        p_submission_type       => null,                                              -- no distinction on type in HALO - submission type is instead used to select the appropriate workflow
                        p_master_wf_id          => v_wf_id,
                        p_master_coreprocess    => v_procallocated,
                        p_report_form           => v_form,
                        p_parent_id             => v_icsr_master_id,
                        p_master_user_id        => v_investigator,
                        p_master_title          => 'Argus Submission - ' || sub_rec.regreportid,
                        p_master_notes          => 'Argus initiated Submission record',
                        p_master_product_id     => v_product_id,
                        p_submit_date           => v_submit_date,
                        p_submission_version    => sub_rec.submissionversion,
                        p_listedness            => v_listed,
                        p_serious               => v_serious,
                        p_lt                    => v_lt,
                        p_fatal                 => v_death,
                        p_coi                   => v_coi,
                        p_exp_criteria          => v_criteria,
                        p_meddrallt             => vllt,
                        p_dev_problem_code      => v_complaint_code,
                        p_c_1_1                 => v_c11,
                        p_related               => v_related,
                        p_updateexistingsubmid  => v_submissionid,
                        p_nullifyammend         => sub_rec.nullifyammend,
                        p_latestreceiptdate     => v_latestreceiptdate,
                        p_license_id            => v_license_id,
                        p_license_auth_num      => v_license_auth_num,
                        p_icsr_revision         => v_icsr_revision
                    );
                end if;

            end;

        else
         -- Create submission record
            halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 2,
                                     'INFO: Processing Submission record: Creating new submission record(s) --> ');

         -- INVESTIGATOR SUBMISSIONS - SENT TO ALL RELEVANT INVESTIGATORS
            if gom_get_common_profile_value('HALO-Argus Integration Config - Submission', 'Investigator Destination name') = sub_rec.destination
            then
                v_wf_id := gom_get_common_profile_value('HALO-Argus Integration Config - Submission', 'Investigator notification workflow ID'
                );
                if v_wf_id is not null then
                    open v_investigators for 'select "INVESTIGATOR" from VIEW_CLINICAL_STUDIES vs
                    left join VIEW_INVESTIGATOR_SITES_INVESTIGATORS inv
                    on GOM_CHECK_MULTI_VAL_LOV(vs."Investigator site IDs", inv.SITE_ID) = 1
                    WHERE "Title" = :1'
                        using v_study_name;

                    loop
                        fetch v_investigators into v_investigator;
                        exit when v_investigators%notfound;
                  -- process record
                        gom_newsubmission(
                            p_territory             => v_territory,
                            p_duedate               => to_timestamp(sub_rec.duedate, 'yyyymmdd'),
                            p_created               => systimestamp,
                            p_lastchanged           => systimestamp,
                            p_regreportid           => sub_rec.regreportid,
                            p_sdbicsrid             => sub_rec.sdbnumber,
                            p_sdbrulename           => 'Scheduled in Safety Database (Rule: '
                                             || nvl(v_rule, 'Manually scheduled')
                                             || ', Case: '
                                             || sub_rec.sdbnumber
                                             || ', Submission Type: '
                                             || sub_rec.submissiontype
                                             || ')',
                            p_submissionreqrecordid => v_halo_reg_req_id,
                            p_orgentity_dest        => v_orgentity,
                            p_master_orgentity_id   => gom_user_orgentity(v_investigator),
                            p_submission_id         => v_submissionid,
                            p_submission_type       => null,                                           -- no distinction on type in HALO - submission type is instead used to select the appropriate workflow
                            p_master_wf_id          => v_wf_id,
                            p_master_coreprocess    => v_procallocated,
                            p_report_form           => v_form,
                            p_parent_id             => v_icsr_master_id,
                            p_master_user_id        => v_investigator,
                            p_master_title          => 'Argus Submission - ' || sub_rec.regreportid,
                            p_master_notes          => 'Argus initiated Submission record',
                            p_master_product_id     => v_product_id,
                            p_submission_version    => sub_rec.submissionversion,
                            p_submit_date           => v_submit_date,
                            p_listedness            => v_listed,
                            p_serious               => v_serious,
                            p_lt                    => v_lt,
                            p_fatal                 => v_death,
                            p_coi                   => v_coi,
                            p_exp_criteria          => v_criteria,
                            p_meddrallt             => vllt,
                            p_dev_problem_code      => v_complaint_code,
                            p_c_1_1                 => v_c11,
                            p_related               => v_related,
                            p_nullifyammend         => sub_rec.nullifyammend,
                            p_updateexistingsubmid  => 0,
                            p_latestreceiptdate     => v_latestreceiptdate,
                            p_license_id            => v_license_id,
                            p_license_auth_num      => v_license_auth_num,
                            p_icsr_revision         => v_icsr_revision
                        );

                        halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 2,
                                                 'INFO: SDB_GET_SUBMISSION_STATUS Submission record created: ' || v_submissionid);

                        sdb_wf_new_task_instance(v_default_task_id, v_wf_id, v_submissionid, v_revision, v_territory,
                                                 'Workflow task initiated from Safety DB. SDB No: '
                                                 || sub_rec.sdbnumber
                                                 || '.', v_new_instance_id);

                    end loop;

                    close v_investigators;
                else
                    halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 3,
                                             'INFO: SDB_GET_SUBMISSION_STATUS Unable to initiate investigator workflow - please check that a workflow is configured'
                                             );
                end if;

            else
            -- NON-INVESTIGATOR SUBMISSIONS
                gom_newsubmission(
                    p_territory             => v_territory,
                    p_duedate               => to_timestamp(sub_rec.duedate, 'yyyymmdd'),
                    p_created               => systimestamp,
                    p_lastchanged           => systimestamp,
                    p_regreportid           => sub_rec.regreportid,
                    p_sdbicsrid             => sub_rec.sdbnumber,
                    p_sdbrulename           => 'Scheduled in Safety Database (Rule: '
                                     || nvl(v_rule, 'Manually scheduled')
                                     || ', Case: '
                                     || sub_rec.sdbnumber
                                     || ', Submission Type: '
                                     || sub_rec.submissiontype
                                     || ')',
                    p_submissionreqrecordid => v_halo_reg_req_id,
                    p_orgentity_dest        => v_orgentity,
                    p_master_orgentity_id   => gom_user_orgentity(v_master_user_id),
                    p_submission_id         => v_submissionid,
                    p_submission_type       => null,                                                 -- no distinction on type in HALO - submission type is instead used to select the appropriate workflow
                    p_master_wf_id          => v_wf_id,
                    p_master_coreprocess    => v_procallocated,
                    p_report_form           => v_form,
                    p_parent_id             => v_icsr_master_id,
                    p_master_user_id        => v_master_user_id,
                    p_master_title          => 'Argus Submission - ' || sub_rec.regreportid,
                    p_master_notes          => 'Argus initiated Submission record',
                    p_master_product_id     => v_product_id,
                    p_submit_date           => v_submit_date,
                    p_submission_version    => sub_rec.submissionversion,
                    p_listedness            => v_listed,
                    p_serious               => v_serious,
                    p_lt                    => v_lt,
                    p_fatal                 => v_death,
                    p_coi                   => v_coi,
                    p_exp_criteria          => v_criteria,
                    p_meddrallt             => vllt,
                    p_dev_problem_code      => v_complaint_code,
                    p_c_1_1                 => v_c11,
                    p_related               => v_related,
                    p_nullifyammend         => sub_rec.nullifyammend,
                    p_updateexistingsubmid  => 0,
                    p_latestreceiptdate     => v_latestreceiptdate,
                    p_license_id            => v_license_id,
                    p_license_auth_num      => v_license_auth_num,
                    p_icsr_revision         => v_icsr_revision
                );

                halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 2,
                                         'INFO: SDB_GET_SUBMISSION_STATUS Submission record created: ' || v_submissionid);

            end if;

        end if;

      -- Non-investigator and non-deletion logic - existing record is present > Handle workflow status update
        if
            v_new_instance_id is null
            and gom_get_common_profile_value('HALO-Argus Integration Mappings - Submission state name', sub_rec.reportstatus) <> 'Deleted'
        then
         -- If the current SDB state is different from the HALO task then check for a match somewhere in the current workflow. If found then move to that workflow.
         -- Get current workflow task
            begin
                v_current_task_id := gom_wf_current_task_id(v_submissionid);
            exception
                when no_data_found then
                    v_current_task_id := null;
            end;

         -- Get current task instance id
            begin
                v_wf_task_instance_id := gom_wf_current_task_inst_id(v_submissionid);
            exception
                when no_data_found then
                    v_wf_task_instance_id := null;
            end;

         -- Look for a matching task in HALO (based on lookup in common profiles to map Argus states with HALO states)
            begin
                select
                    wf_task_id
                into v_new_task_id
                from
                    gom_wf_tasks
                where
                        wf_id = v_wf_id
                    and wf_task_name = gom_get_common_profile_value('HALO-Argus Integration Mappings - Submission state name', sub_rec.reportstatus
                    );

            exception
                when no_data_found then
                    v_new_task_id := null;
                    halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 3,
                                             'INFO: SDB_GET_SUBMISSION_STATUS No task configured in HALO for the Argus state: ' || sub_rec.reportstatus
                                             );

            end;

            if
                v_new_task_id is not null
                and v_argussubmissiontype = 'Automatic'
            then
            -- record is not in active workflow -> create new task
                if v_current_task_id is null then
                    sdb_wf_new_task_instance(v_new_task_id, v_wf_id, v_submissionid, v_revision, null,
                                             'Workflow task initiated from Safety DB. SDB No: '
                                             || sub_rec.sdbnumber
                                             || '.', v_new_instance_id);

                    halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 2,
                                             'INFO: SDB_GET_SUBMISSION_STATUS record is not in active workflow -> create new task. Instance: ' || v_new_instance_id
                                             );

                end if;

            -- New task ID is equal to the existing task -> Do nothing
                if
                    v_current_task_id is not null
                    and v_new_task_id = v_current_task_id
                then
                    halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 2,
                                             'INFO: SDB_GET_SUBMISSION_STATUS New task ID is equal to the existing task -> Do nothing!. Instance: ' || v_new_instance_id
                                             );

                end if;

            -- New task ID is different from the existing task -> Complete and move to the next workflow task (bypass intermediate steps)
                if
                    v_current_task_id is not null
                    and v_new_task_id <> v_current_task_id
                then
                    sdb_complete_wf_step(v_wf_task_instance_id);
               -- Create the new task received from Argus
                    sdb_wf_new_task_instance(v_new_task_id, v_wf_id, v_submissionid, v_revision, null,
                                             'Workflow task initiated from Safety DB. SDB No: '
                                             || sub_rec.sdbnumber
                                             || '.', v_new_instance_id);

                    halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 2,
                                             'INFO: SDB_GET_SUBMISSION_STATUS New task ID is different from the existing task -> Complete and move to the next workflow task. Instance: ' || v_wf_task_instance_id
                                             );

                end if;

            elsif v_argussubmissiontype = 'Manual' then                                                                                                            -- Trigger default workflow initial task
                if v_current_task_id is null then                                                                                                                 -- Only trigger if not already in workflow
                    sdb_wf_new_task_instance(v_default_task_id, v_wf_id, v_submissionid, v_revision, null,
                                             'Workflow task initiated from Safety DB. SDB No: '
                                             || sub_rec.sdbnumber
                                             || '.', v_new_instance_id);

                    halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 2,
                                             'INFO: SDB_GET_SUBMISSION_STATUS Trigger default workflow initial task. Instance:  ' || v_new_instance_id
                                             );

                end if;
            end if;

        end if;

      -- Update submission record as processed
        update sdb_submission_data
        set
            processed = systimestamp,
            process_record_id = v_submissionid
        where
            id = sub_rec.id;

        halo_db_logger.write_log('Submissions', 'HALO', null, 'SDB_GET_SUBMISSION_STATUS', 2,
                                 'INFO: SDB_GET_SUBMISSION_STATUS Submission record processing - Finalized. ID ' || sub_rec.id);

    end loop;

exception
    when others then
        halo_db_logger.write_log('Submissions',
                                 'HALO',
                                 null,
                                 'SDB_GET_SUBMISSION_STATUS',
                                 4,
                                 'ERROR: SDB_GET_SUBMISSION_STATUS: An unexpected error occurred during check of submission status ('
                                 || v_error_location
                                 || '): '
                                 || substr(sqlerrm, 1, 2000));
end;
/


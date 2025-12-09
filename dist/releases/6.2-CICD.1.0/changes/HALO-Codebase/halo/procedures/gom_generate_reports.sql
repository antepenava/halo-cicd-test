-- liquibase formatted sql
-- changeset HALO:1764324931543 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_generate_reports.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_generate_reports.sql:null:eee71623f972bd064290c1708836059b9f007526:create

create or replace procedure halo.gom_generate_reports (
    p_instance_id         in number default null,
    p_master_id           in number default null, 
  -- Used for ad hoc printing:
    p_destination         in number default null,
    p_sender              in number default null,
    p_report_type         in varchar2 default null,
    p_sender_identifier   in varchar2 default null,
    p_receiver_identifier in varchar2 default null,
    p_blinding            in number default null,
    p_privacy             in number default null,
    p_attach_to_master_id in number default null
) is   
------------------------------------------------   
-- Purpose:            Generates reports and uploads to the record attachment repository. The automation assumes that the ICSR data are present in the parent record of the current record (i.e. the automation runs on Submission records)   
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update   
-- Changes:            1.0, 2020-06-22 Created (MHP)   
--                     2.0, 2020-08-02 PSP, changes to generic function handling all reporting formats   
--                     3.0, 2020-11-05 PSP, added support for E2B XML (R2) PSUR report type (HALO 2.3.1)   
--                     4.0, 2020-11-16 PSP, updated file naming convention to exclude instance ID (this allows overwriting of existing submission when re-generating)  
--                     5.0, 2021-02-23 PSP, updated to generate C.1.1 automatically according rules for WWUI, if not already present or if invalid. If C_1_8_1 is the same as C_1_1 (and invalid) it will also be updated  
--                     6.0, 2021-04-04 PSP, Added support for Korea R3  
--                     7.0, 2021-05-09 PSP, Updated If C_1_8_1 is the same as C_1_1 (and invalid) it will also be updated   
--                     8.0, 2021-08-27 PSP, HALO-37: Updated to use the new GOM_ADD_ATTACHMENT to upload files to attachment storage
--                     9.0, 15-11-2021      HLP-233: Updated to align with changes to gom_orgentities (reporting destination details)
--                     9.1, 10-01-2021 PSP, Updated to generate MIR XML documents 
--                     9.2, 04-02-2022 PSP, Updated to allow ad-hoc generation of reports (providing the actual record ID and report format) 
--                     10.0, 02-05-2022 PSP: HLP-850: Added GOM_GET_XML_R3_CHINA
--                     10.1, 10-05-2022 PSP: HLP-448: Added passing of primary suspect product ID for the ICSR (product triggering schedule), added p_attach_to_master_id
--                     11.1, 09-06-2022 PSP: HLP-1361: Added lookup to get the local product ID instead of taking it directly from lv_numval_23
--                     12.0, 15-08-2022 PSP: Added MIR Flavour (JIRA HLP-1999)      
--                     13.0, 23-08-2022 PSP: HLP-2125: Updated to use p_sender_destination_id instead of p_destination_id for R3 reports
--					   14.0  12-11-2022 AJ: HLP-2402 changed the flavor for export xml from standard to HCP.
--                     15.0 21-03-2023 PSP: Updated error message to clarify scenarious that could break generation (general usability improvement) 
--                     16.0 17-04-2023 AJ:  HLP-2930 Changed file name convention
--                     17.0, 03-06-2023 PSP: HLP-2930 Updated name format to use correct timestamp format 
--                     18.0 26-06-2023 AJ:  HLP-5496 Changed file name to have receiver id instead of sender id
--                     19.0 26-06-2023 AJ:  HLP-5495 Changed file name to remove "_" for redant filename added in config for ICSR
--                     20.0, 14-07-2023 VK: HLP-5593 Updated the automator branch to initialize gom_process_child if it doesn't exist yet 
--                     21.0, 17-07-2023 JD: HLP-5372 Updated select for variable l_primaryProductAuthNo
--                     22.0, 2023-08-09 VK: HLP-5949 Added support for l_preserve_licence_flag. If rule that triggered the submission has this option enabled no product info is passed on to functions
--                     23.0, 2023-08-10 JAK: HLP-6030 - Updated to handle recalculation of c.1.8.1 if it is invalid.
--                     23.1, 2023-08-30 PSP: HLP-6258 - Added switch logic for "R3 Timestamps and identifiers" (defaults to yes for backwards comp.) and "Privacy default settings"   
--                     23.2, 2023-09-01 JAK: HLP-6104 - Update the outbound filename prefix to restore old prefix prior to HLP-2930 if no prefix is configured and to update filename convention to align with ProHALO.
--                     23.3, 2023-10-27 JD:  use E2B_IDENTIFIER configured for owner org to build the wwuid (HLP-6584)
--					   24.0, 2024-01-24 VK: HLP-7794 Moved the WWUID check and update to the dedicated procedure
--                     25.0, 2024-SEP-09 CSP: HLP-9174 / CUST-536: Use new configuration for l_preservec11_flag, update REGEXP logic for c_1_1 and c_1_8_1 and update logic for c_1_1 and c_1_8_1 under "is_invalid" section
--                     26.0, 2024-SEP-11 LM: HLP-9346 Updated a part of a code with procedure GOM_ADD_ICSR_WWUID for populating c_1_1 and c_1_8_1
--                     27.0, 2024-DEC-18 VK: HLP-5774 Added error handling for failiure to generate R2 and R3 format

------------------------------------------------    
    l_master_id                 number := nvl(
        gom_get_instance_master_id(p_instance_id),
        p_master_id
    );
    l_revision                  number := gom_current_prec_revision(l_master_id);
    l_xmlfile                   xmltype := null;
    l_clob                      clob;
    l_blob                      blob;
    l_reporttype                gom_lv.lv_charval1%type;
    l_lang_context              integer := dbms_lob.default_lang_ctx;
    l_warning                   integer := dbms_lob.warn_inconvertible_char;
    l_dest_offset               integer := 1;
    l_source_offset             integer := 1;
    l_case_master_id            number;
    l_destination               number;
    l_sender_identifier         varchar2(100);
    l_receiver_identifier       varchar2(100);
    l_blinding                  number;
    l_privacy                   number;
    l_downgrade_label           varchar2(100);
    l_wwuid                     varchar2(100);
    l_wwuid_valid               number;
    l_c_1_8_1_valid             number;
    l_c_1_8_1                   varchar2(100);
    l_c_1_1                     varchar2(100);
    l_object                    varchar2(500);
    l_filename                  varchar2(500);
    l_id                        number;
    l_step                      varchar2(500);
    l_sender                    number;
    l_primaryproductid          number;
    l_primaryproducttradename   varchar2(255);
    l_primaryproductauthno      varchar2(255);
    l_attach_to_master_id       number := nvl(p_attach_to_master_id, l_master_id);
    l_attach_to_master_revision number := gom_current_prec_revision(l_attach_to_master_id);
    l_outb_file_prefix_id       number;
    l_outb_file_prefix          varchar2(50);
    l_child_exist_flag          number;
    l_preserve_licence_flag     number;
    l_preservec11_flag          varchar2(10 char) := nvl(
        halo.gom_get_common_profile_value('R3 Timestamps and identifiers', 'Preserve original case identifier (c.1.1)'),
        'Yes'
    );
    l_submissionreccount        number;
    l_wwuid_rec_org             number;
    l_wwuid_sender_id           varchar(100);
    l_timeline                  number;
    l_expedited                 varchar2(50);
    l_message_num               number;
begin   

  -- Statement for debugging HLP-9174
    halo_db_logger.write_log('Core',
                             'HALO',
                             null,
                             'GOM_GENERATE_REPORTS',
                             1,
                             'GOM_GENERATE_REPORTS: p_instance_id: '
                             || to_char(p_instance_id)
                             || ', p_master_id: '
                             || to_char(p_master_id)
                             || ', l_master_id: '
                             || to_char(l_master_id)
                             || '. ');

    dbms_lob.createtemporary(l_clob, false);
    dbms_lob.createtemporary(l_blob, false);
    if p_instance_id is not null then
        begin
            select
                child_id
            into l_child_exist_flag
            from
                gom_process_child
            where
                    child_id = l_master_id
                and child_current_revision = 1;

        exception
            when no_data_found then
                l_child_exist_flag := null;
                if l_child_exist_flag is null then
                    gom_create_child_record(
                        p_child_id        => l_master_id,
                        p_page_id         => 116,
                        p_child_unique_id => gom_process_child_unique_id_seq.nextval,
                        p_child_num_6     => nvl(
                            halo.gom_get_common_profile_value('Privacy default settings', 'Default Submission privacy value'),
                            1
                        )
                    );

                end if;

        end;

        begin   
     -- Get properties of the Submission record and the parent ICSR record - THIS IS APPLICABLE WHEN USING THE PROCEDURE AS AN AUTOMATOR
            select
                gm.master_orgentity_dest_id,
                gm.master_orgentity_id,
                gm.master_parent_id,
                lv.lv_charval1,
                sender.e2b_identifier,
                dest.e2b_identifier,
                dest.outb_file_prefix_id,
                gc.child_num_3,
                nvl(gc.child_num_6, 1),
                decode(child_num_21, 1, 'DOWNGRADE_', ''),


        -- Get the ID (PK) of the primary product (lookup via the product_id in the mapped products). We use this to replace the product in the R3 with the local attributes for the specific submission
                (
                    select
                        min(id)
                    from
                             gom_e2br3_g_k d -- Look in the ICSR product records
                        join halo.map_reported_term m on d.map_reported_term_id = m.map_reported_term_id -- .. where we have a mapped product
                        join halo.mpd_pi_link_mp    l on m.mpd_pi_id = l.mpd_pi_id
                        join halo.mpd_mp            mp on mp.mpd_mp_id = l.mpd_mp_id
                    where
                            d.g_k_1 = 1 -- Suspects only
                        and d.master_id = gm.master_parent_id
                        and d.revision = gom_current_prec_revision(d.master_id)
                        and mp.master_id = gc.child_num_23 -- .. which is identical to the product stored in the Submission record as the triggger product
                ),
                (
                    select
                        master_title
                    from
                        gom_process_master
                    where
                            master_id = gc.child_num_24
                        and current_revision = 1
                ), -- License
                gc.child_char255_15, -- Auth. num (updated for hlp-5372 - prev value: gc.child_num_25)
                nvl(to_number(gc.child_char255_12), 0), -- Preserve license flag, stored as char
                decode(
                    round(gm.master_duedate - gc.child_date_3),
                    15,
                    1,
                    5,
                    4,
                    30,
                    5,
                    7,
                    6,
                    2
                ),--Calculation for FDA.C.1.7.1
                nvl(gc.child_char255_11, 'false')--C.1.7
            into
                l_destination,
                l_sender,
                l_case_master_id,
                l_reporttype,
                l_sender_identifier,
                l_receiver_identifier,
                l_outb_file_prefix_id,
                l_blinding,
                l_privacy,
                l_downgrade_label,
                l_primaryproductid,
                l_primaryproducttradename,
                l_primaryproductauthno,
                l_preserve_licence_flag,
                l_timeline,
                l_expedited
            from
                gom_process_master gm -- Submission record   
                left join gom_process_child  gc on gc.child_id = gm.master_id
                                                  and gc.child_revision = gm.revision
                join gom_orgentities    dest on dest.orgentities_id = gm.master_orgentity_dest_id
                                             and dest.current_revision = 1 -- Reporting destination record   
                join gom_orgentities    sender on sender.orgentities_id = gm.master_orgentity_id
                                               and sender.current_revision = 1 -- Sender 
                join gom_lv             lv on lv.lv_refid = 10 -- Submission Type   
                                  and lv.lv_numval1 = gm.master_type
                                  and lv.lv_numval2 = gm.master_wf_id
            where
                    gm.master_id = l_master_id
                and gm.current_revision = 1;

        exception
            when no_data_found then
                null; -- Handled below   
        end;

        halo_db_logger.write_log('Core',
                                 'HALO',
                                 null,
                                 'GOM_GENERATE_REPORTS',
                                 1,
                                 'GOM_GENERATE_REPORTS: l_case_master_id: '
                                 || to_char(l_case_master_id)
                                 || '. ');

        select
            count(1)
        into l_submissionreccount
        from
            gom_process_master m
        where
                m.current_revision = 1
            and nvl(master_deactivated, 0) = 0
            and m.master_coreprocess = 3 /* Submissions */
            and ( m.master_parent_id = l_case_master_id
                  or exists (
                select
                    1
                from
                    gom_process_master_linked_records x
                where
                        x.master_id = l_case_master_id
                    and x.revision = gom_current_prec_revision(l_case_master_id)
                    and x.linked_master_id = m.master_id
            ) );

      --Preserve license logic. If flag is true, no product data is passed on to generation functions. Instead ICSR case data is used.
        if l_preserve_licence_flag = 1 then
            l_primaryproductid := null;
            l_primaryproducttradename := null;
            l_primaryproductauthno := null;
        end if;

    else -- Use provided properties - THIS IS APPLICABLE WHEN DOING ADD HOC PRINTING VIA PAGE 167
        l_destination := p_destination;
        l_sender := p_sender;
        l_reporttype := p_report_type;
        l_sender_identifier := p_sender_identifier;
        l_receiver_identifier := p_receiver_identifier;
        l_blinding := p_blinding;
        l_privacy := p_privacy;
        l_case_master_id := p_master_id; -- Same as l_master_id for ad hoc printing
        l_expedited := 'false'; --set C.1.7. to false for manually generated submissions
    end if;

    l_step := 'Checking if destination is available..';
    if l_destination is not null then  
      -- Make sure the case has a valid WWUI / Safety report ID - if not, generate a new ID  

        l_step := 'Checking if master ID for the ICSR is provided..';
        if l_case_master_id is not null then
            -- Logging statement for debugging HLP-9174
            halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GENERATE_REPORTS', 1,
                                     'GOM_GENERATE_REPORTS: Firing GOM_ADD_ICSR_WWUID FOR CASE: '
                                     || l_case_master_id
                                     || '.');

            gom_add_icsr_wwuid(p_master_id => l_case_master_id); -- JIRA HLP-9346
        end if;

        l_step := 'Performing various validations of case type and identifiers..';
        if
            l_case_master_id is not null
            and l_reporttype is not null
            and ( (
                l_sender_identifier is not null
                and l_receiver_identifier is not null
            )
            or instr(l_reporttype, 'E2B') = 0 )
        then    
          -- Make sure that unblinded reports are not marked as "N/A" in the blinding flag on the submission record - if so, switch to blinded (worst case)  
            l_step := 'Checking blinding status of the ICSR..';
            if
                gom_case_blinding_status(p_master_id => l_case_master_id) = 'UNBLINDED'
                and nvl(l_blinding, 2) = 2
            then -- NA  
                l_blinding := 1; -- Blind  
            end if;

            if
                p_instance_id is null
                and gom_wf_current_task_inst_id(l_case_master_id) is null
            then
                l_message_num := l_case_master_id;
            else
                l_message_num := nvl(p_instance_id,
                                     gom_wf_current_task_inst_id(l_case_master_id));
            end if;

          -- ##### REPORT FORMATS #############   

            if l_reporttype = 'E2B XML (R3)' then
                l_step := 'Processing R3 format..';
                begin   
                -- Generate product- and Event UUIDs  
                    update gom_e2br3_g_k
                    set
                        uuid = random_uuid()
                    where
                            master_id = l_case_master_id
                        and revision = gom_current_prec_revision(l_case_master_id)
                        and uuid is null;

                    update gom_e2br3_e
                    set
                        uuid = random_uuid()
                    where
                            master_id = l_case_master_id
                        and revision = gom_current_prec_revision(l_case_master_id)
                        and uuid is null;

                    l_xmlfile := gom_get_xml_r3(
                        p_master_id               => l_case_master_id,
                        p_revision                => gom_current_prec_revision(l_case_master_id),
                        p_sender_destination_id   => l_sender,
                        p_senderidentifier        => l_sender_identifier,
                        p_receiveridentifier      => l_receiver_identifier,
                        p_blinding                => l_blinding,
                        p_privacy                 => l_privacy,
                        p_messagenum              => l_message_num,
                        p_primaryproductid        => l_primaryproductid,
                        p_primaryproducttradename => l_primaryproducttradename,
                        p_primaryproductauthno    => l_primaryproductauthno,
                        p_expedited               => l_expedited
                    );

                    if l_xmlfile.getclobval() like '<E2BERROR>%' then
                        update gom_wf_task_instance
                        set
                            wf_flag_task_step = 1,
                            wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. For details on the errors, please see the XML file.'
                        where
                            wf_task_instance_id = p_instance_id;

                    end if;

                exception
                    when others then
                        update gom_wf_task_instance
                        set
                            wf_flag_task_step = 1,
                            wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. For details on the errors, please see the general application log.'
                        where
                            wf_task_instance_id = p_instance_id;

                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GENERATE_REPORTS', 1,
                                                 'ERROR: GOM_GENERATE_REPORTS - Unable to process report for submission '
                                                 || l_master_id
                                                 || '. E2B R3 generation failed. '
                                                 || sqlerrm);

                end;

            elsif l_reporttype = 'E2B XML (R3-FDA)' then
                l_step := 'Processing R3 FDA format..';
                begin   
                -- Generate product- and Event UUIDs  
                    update gom_e2br3_g_k
                    set
                        uuid = random_uuid()
                    where
                            master_id = l_case_master_id
                        and revision = gom_current_prec_revision(l_case_master_id)
                        and uuid is null;

                    update gom_e2br3_e
                    set
                        uuid = random_uuid()
                    where
                            master_id = l_case_master_id
                        and revision = gom_current_prec_revision(l_case_master_id)
                        and uuid is null;

                    l_xmlfile := gom_get_xml_r3_fda(
                        p_master_id               => l_case_master_id,
                        p_revision                => gom_current_prec_revision(l_case_master_id),
                        p_sender_destination_id   => l_sender,
                        p_senderidentifier        => l_sender_identifier,
                        p_receiveridentifier      => l_receiver_identifier,
                        p_blinding                => l_blinding,
                        p_privacy                 => l_privacy,
                        p_messagenum              => l_message_num,
                        p_primaryproductid        => l_primaryproductid,
                        p_primaryproducttradename => l_primaryproducttradename,
                        p_primaryproductauthno    => l_primaryproductauthno,
                        p_timeline                => nvl(l_timeline, 2),
                        p_expedited               => l_expedited
                    );

                    if l_xmlfile.getclobval() like '<E2BERROR>%' then
                        update gom_wf_task_instance
                        set
                            wf_flag_task_step = 1,
                            wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. For details on the errors, please see the XML file.'
                        where
                            wf_task_instance_id = p_instance_id;

                    end if;

                exception
                    when others then
                        update gom_wf_task_instance
                        set
                            wf_flag_task_step = 1,
                            wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. For details on the errors, please see the general application log.'
                        where
                            wf_task_instance_id = p_instance_id;

                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GENERATE_REPORTS', 4,
                                                 'ERROR: GOM_GENERATE_REPORTS - Unable to process report for submission '
                                                 || l_master_id
                                                 || '. E2B R3 generation failed. '
                                                 || sqlerrm);

                end;

            elsif l_reporttype = 'MIR' then
                l_step := 'Processing MIR format..';
                begin
                    l_xmlfile := mir_export_xml.get_mir_incident(
                        p_master_id => l_case_master_id,
                        p_flavour   => mir_export_xml.k_mir_flavor_only_incident
                    );

                exception
                    when others then
                        update gom_wf_task_instance
                        set
                            wf_flag_task_step = 1,
                            wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. For details on the errors, please see the general application log.'
                        where
                            wf_task_instance_id = p_instance_id;

                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GENERATE_REPORTS', 4,
                                                 'ERROR: GOM_GENERATE_REPORTS - Unable to process report for submission '
                                                 || l_master_id
                                                 || '. MIR generation failed. '
                                                 || sqlerrm);

                end;

            elsif l_reporttype = 'E2B XML (R3 KOREA)' then
                l_step := 'Processing R3 Korea format..';
                begin   

                -- Generate product- and Event UUIDs  
                    update gom_e2br3_g_k
                    set
                        uuid = random_uuid()
                    where
                            master_id = l_case_master_id
                        and revision = gom_current_prec_revision(l_case_master_id)
                        and uuid is null;

                    update gom_e2br3_e
                    set
                        uuid = random_uuid()
                    where
                            master_id = l_case_master_id
                        and revision = gom_current_prec_revision(l_case_master_id)
                        and uuid is null;

                    l_xmlfile := gom_get_xml_r3_korea(
                        p_master_id               => l_case_master_id,
                        p_revision                => gom_current_prec_revision(l_case_master_id),
                        p_sender_destination_id   => l_sender,
                        p_senderidentifier        => l_sender_identifier,
                        p_receiveridentifier      => l_receiver_identifier,
                        p_blinding                => l_blinding,
                        p_privacy                 => l_privacy,
                        p_messagenum              => l_message_num,
                        p_primaryproductid        => l_primaryproductid,
                        p_primaryproducttradename => l_primaryproducttradename,
                        p_primaryproductauthno    => l_primaryproductauthno,
                        p_expedited               => l_expedited
                    );

                exception
                    when others then
                        update gom_wf_task_instance
                        set
                            wf_flag_task_step = 1,
                            wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. For details on the errors, please see the general application log.'
                        where
                            wf_task_instance_id = p_instance_id;

                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GENERATE_REPORTS', 4,
                                                 'ERROR: GOM_GENERATE_REPORTS - Unable to process report for submission '
                                                 || l_master_id
                                                 || '. E2B R3 (Korea) generation failed. '
                                                 || sqlerrm);

                end;

            elsif l_reporttype = 'E2B XML (R3 CHINA)' then
                l_step := 'Processing R3 China format..';
                begin   

                -- Generate product- and Event UUIDs  
                    update gom_e2br3_g_k
                    set
                        uuid = random_uuid()
                    where
                            master_id = l_case_master_id
                        and revision = gom_current_prec_revision(l_case_master_id)
                        and uuid is null;

                    update gom_e2br3_e
                    set
                        uuid = random_uuid()
                    where
                            master_id = l_case_master_id
                        and revision = gom_current_prec_revision(l_case_master_id)
                        and uuid is null;

                    l_xmlfile := gom_get_xml_r3_china(
                        p_master_id               => l_case_master_id,
                        p_revision                => gom_current_prec_revision(l_case_master_id),
                        p_sender_destination_id   => l_sender,
                        p_senderidentifier        => l_sender_identifier,
                        p_receiveridentifier      => l_receiver_identifier,
                        p_blinding                => l_blinding,
                        p_privacy                 => l_privacy,
                        p_messagenum              => l_message_num,
                        p_primaryproductid        => l_primaryproductid,
                        p_primaryproducttradename => l_primaryproducttradename,
                        p_primaryproductauthno    => l_primaryproductauthno,
                        p_expedited               => l_expedited
                    );

                exception
                    when others then
                        update gom_wf_task_instance
                        set
                            wf_flag_task_step = 1,
                            wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. For details on the errors, please see the general application log.'
                        where
                            wf_task_instance_id = p_instance_id;

                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GENERATE_REPORTS', 4,
                                                 'ERROR: GOM_GENERATE_REPORTS - Unable to process report for submission '
                                                 || l_master_id
                                                 || '. E2B R3 (China) generation failed. '
                                                 || sqlerrm);

                end;

            elsif l_reporttype = 'E2B XML (R2)' then
                l_step := 'Processing R2 format..';
                begin   
              -- Use l_destination for both sender and receiver since both are configured on the destination org. entity                                  
                    l_clob := gom_generate_r2(
                        p_master_id               => l_case_master_id,
                        p_sender                  => l_sender_identifier,
                        p_receiver                => l_receiver_identifier,
                        p_blinding                => l_blinding,
                        p_privacy                 => l_privacy,
                        p_messagenum              => l_message_num,
                        p_rep_destination_id      => l_destination,
                        p_sender_id               => l_sender,
                        p_primaryproductid        => l_primaryproductid,
                        p_primaryproducttradename => l_primaryproducttradename,
                        p_primaryproductauthno    => l_primaryproductauthno,
                        p_expedited               => l_expedited
                    );

                    if l_clob like '<Error>%' then
                        update gom_wf_task_instance
                        set
                            wf_flag_task_step = 1,
                            wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. For details on the errors, please see the XML file.'
                        where
                            wf_task_instance_id = p_instance_id;

                    end if;

                exception
                    when others then
                        update gom_wf_task_instance
                        set
                            wf_flag_task_step = 1,
                            wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. For details on the errors, please see the general application log.'
                        where
                            wf_task_instance_id = p_instance_id;

                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GENERATE_REPORTS', 4,
                                                 'ERROR: GOM_GENERATE_REPORTS - Unable to process report for submission '
                                                 || l_master_id
                                                 || '. E2B R2 generation failed. '
                                                 || sqlerrm);

                end;

            elsif l_reporttype = 'E2B XML (R2-CP)' then
                l_step := 'Processing R2-combination product format..';
                begin   
              -- Use l_destination for both sender and receiver since both are configured on the destination org. entity                                  
                    l_clob := gom_generate_r2_combprod(
                        p_master_id               => l_case_master_id,
                        p_sender                  => l_sender_identifier,
                        p_receiver                => l_receiver_identifier,
                        p_blinding                => l_blinding,
                        p_privacy                 => l_privacy,
                        p_messagenum              => l_message_num,
                        p_rep_destination_id      => l_destination,
                        p_sender_id               => l_sender,
                        p_primaryproductid        => l_primaryproductid,
                        p_primaryproducttradename => l_primaryproducttradename,
                        p_primaryproductauthno    => l_primaryproductauthno
                    );

                exception
                    when others then
                        update gom_wf_task_instance
                        set
                            wf_flag_task_step = 1,
                            wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. For details on the errors, please see the general application log.'
                        where
                            wf_task_instance_id = p_instance_id;

                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GENERATE_REPORTS', 4,
                                                 'ERROR: GOM_GENERATE_REPORTS - Unable to process report for submission '
                                                 || l_master_id
                                                 || '. E2B R2 CP generation failed. '
                                                 || sqlerrm);

                end;

            elsif l_reporttype = 'E2B XML (R2) PSUR' then
                l_step := 'Processing R2-PSUR format..';
                begin   
              -- Use l_destination for both sender and receiver since both are configured on the destination org. entity                                  
                    l_clob := gom_generate_r2(
                        p_master_id          => l_case_master_id,
                        p_sender             => l_sender_identifier,
                        p_receiver           => l_receiver_identifier,
                        p_blinding           => l_blinding,
                        p_privacy            => l_privacy,
                        p_messagenum         => l_message_num,
                        p_rep_destination_id => l_destination,
                        p_reporttype         => 'psur',
                        p_sender_id          => l_sender,
                        p_expedited          => l_expedited
                    );

                    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GENERATE_REPORTS', 1,
                                             'DEBUG: Case '
                                             || l_case_master_id
                                             || ' p_blinding '
                                             || l_blinding);

                exception
                    when others then
                        update gom_wf_task_instance
                        set
                            wf_flag_task_step = 1,
                            wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. For details on the errors, please see the general application log.'
                        where
                            wf_task_instance_id = p_instance_id;

                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GENERATE_REPORTS', 4,
                                                 'ERROR: GOM_GENERATE_REPORTS - Unable to process report for submission '
                                                 || l_master_id
                                                 || '. E2B R2 generation failed. '
                                                 || sqlerrm);

                end;

            elsif l_reporttype = 'CIOMS' then
                begin
                    l_step := 'Processing CIOMS..';
                    gom_print_template(
                        p_process_record_id       => l_master_id,
                        p_process_record_revision => gom_current_prec_revision(l_master_id),
                        p_template_id             => gom_get_common_profile_value('Autogeneration template ID', 'CIOMS'),
                        p_format                  => 'application/pdf',
                        p_download_locally        => 0,
                        p_run_backend             => 1,
                        p_filename                => l_downgrade_label
                                      || 'CIOMS'
                                      || l_master_id
                                      || '_v'
                                      || gom_current_prec_revision(l_master_id)
                    );   


              -- Update the submission number  
                    update gom_process_child
                    set
                        child_char255_1 = p_instance_id
                    where
                            child_id = l_master_id
                        and child_current_revision = 1;

                    gom_complete_wf_step_bot(p_instance_id);
                    return; -- GOM_PRINT_TEMPLATE handles upload - nothing more to do   
                exception
                    when others then
                        update gom_wf_task_instance
                        set
                            wf_flag_task_step = 1,
                            wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. For details on the errors, please see the general application log.'
                        where
                            wf_task_instance_id = p_instance_id;

                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GENERATE_REPORTS', 4,
                                                 'ERROR: GOM_GENERATE_REPORTS - Unable to process report for submission '
                                                 || l_master_id
                                                 || '. CIOMS generation failed. '
                                                 || sqlerrm);

                end;
            elsif l_reporttype = 'Adverse Incident Report' then
                begin
                    l_step := 'Processing Adverse Incident Report..';
                    gom_print_template(
                        p_process_record_id       => l_master_id,
                        p_process_record_revision => gom_current_prec_revision(l_master_id),
                        p_template_id             => gom_get_common_profile_value('Autogeneration template ID', 'Adverse Incident Report'
                        ),
                        p_format                  => 'application/pdf',
                        p_download_locally        => 0,
                        p_run_backend             => 1,
                        p_filename                => l_downgrade_label
                                      || 'AIR'
                                      || l_master_id
                                      || '_v'
                                      || gom_current_prec_revision(l_master_id)
                    );   


              -- Update the submission number  
                    update gom_process_child
                    set
                        child_char255_1 = p_instance_id
                    where
                            child_id = l_master_id
                        and child_current_revision = 1;

                    gom_complete_wf_step_bot(p_instance_id);
                    return; -- GOM_PRINT_TEMPLATE handles upload - nothing more to do   
                exception
                    when others then
                        update gom_wf_task_instance
                        set
                            wf_flag_task_step = 1,
                            wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. For details on the errors, please see the general application log.'
                        where
                            wf_task_instance_id = p_instance_id;

                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GENERATE_REPORTS', 4,
                                                 'ERROR: GOM_GENERATE_REPORTS - Unable to process report for submission '
                                                 || l_master_id
                                                 || '. CIAdverse Incident Report generation failed. '
                                                 || sqlerrm);

                end;
            else  

          -- Other formats - do not auto-generate  
                if p_instance_id is not null then
                    update gom_wf_task_instance
                    set
                        wf_task_instance_notes = 'Report generation skipped (format is not supported for auto-generation)'
                    where
                        wf_task_instance_id = p_instance_id;

                    gom_complete_wf_step_bot(p_instance_id);
                end if;

                return;
            end if;   



            -- ##### END REPORT FORMATS #############   
            l_step := 'Processing file..';
            if l_xmlfile is not null then
                begin
                    select
                        l_xmlfile.getclobval
                    into l_clob
                    from
                        dual;

                end;
            end if;

            dbms_lob.converttoblob(
                dest_lob     => l_blob,
                src_clob     => l_clob,
                amount       => dbms_lob.lobmaxsize,
                dest_offset  => l_dest_offset,
                src_offset   => l_source_offset,
                blob_csid    => dbms_lob.default_csid,
                lang_context => l_lang_context,
                warning      => l_warning
            );      

            -- This criteria should be revised to more explicitly define error scenarios 
            if dbms_lob.getlength(l_clob) > 200 then
                if l_outb_file_prefix_id is not null then
                    select
                        lv_charval1
                    into l_outb_file_prefix
                    from
                        gom_lv
                    where
                            lv_refid = 100128
                        and lv_numval1 = l_outb_file_prefix_id;

                else
            -- HLP-6104 - preserve the initial prefix used prior to HLP-2930
                    l_outb_file_prefix := l_downgrade_label
                                          || 'SUBM_'
                                          || l_master_id
                                          || '_v'
                                          || gom_current_prec_revision(l_master_id)
                                          || '_';
                end if;

                l_filename := l_outb_file_prefix
                              || l_receiver_identifier
                              || '_'
                              || to_char(current_timestamp, 'DD-MM-YYYY_HH24-MI-SS-FF2')
                              || '.xml';

                l_object := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                            || '/'
                            || get_unique_key(l_attach_to_master_id, l_attach_to_master_revision)
                            || '/'
                            || l_filename;

                l_step := 'Attach report to case..';     
                    --HLP-14070
                update gom_attachment
                set
                    comments = null
                where
                        comments = 'Active submission'
                    and master_id = l_attach_to_master_id
                    and revision = l_attach_to_master_revision;

                gom_add_attachment(
                    p_master_id            => l_attach_to_master_id,
                    p_revision             => l_attach_to_master_revision,
                    p_object_store_ref_key => l_object,
                    p_filename             => l_filename,
                    p_title                => l_filename,
                    p_description          => 'Submission record',
                    p_author               => nvl(
                        v('APP_USER'),
                        'Generated by task automation'
                    ),
                    p_comments             => 'Active submission',   --HLP-14070
                    p_related_narrative    => '',
                    p_blob                 => l_blob,
                    p_id                   => l_id
                );

                l_step := 'Complete workflow step..';     

                    -- Complete wf step and move to next   
                gom_complete_wf_step_bot(p_instance_id);   
                    -- Update the submission number (message id) and clear ack. details  
                update gom_process_child
                set
                    child_char255_1 = p_instance_id,
                    child_char255_5 = null, -- Received  
                    child_char255_6 = null, -- Status  
                    child_char4000_1 = null
                where
                        child_id = l_master_id
                    and child_current_revision = 1;

            else -- Generation error  
                l_step := 'Processing generation error logic..';
                l_filename := 'GENERATION_ERRORS_SUBMISSION_'
                              || l_master_id
                              || '_v'
                              || gom_current_prec_revision(l_master_id)
                              || '_'
                              || nvl(l_sender_identifier, 'MISSING_SENDER')
                              || '_'
                              || nvl(l_receiver_identifier, 'MISSING_RECEIVER')
                              || '.log';

                l_step := 'Get error attachment object reference..';
                l_object := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                            || '/'
                            || get_unique_key(l_attach_to_master_id, l_attach_to_master_revision)
                            || '/'
                            || l_filename;

                l_step := 'Add error report..';
                gom_add_attachment(
                    p_master_id            => l_attach_to_master_id,
                    p_revision             => l_attach_to_master_revision,
                    p_object_store_ref_key => l_object,
                    p_filename             => l_filename,
                    p_title                => l_filename,
                    p_description          => 'Error report',
                    p_author               => 'GOM_GENERATE_REPORTS',
                    p_comments             => '',
                    p_related_narrative    => '',
                    p_blob                 => l_blob,
                    p_id                   => l_id
                );

                dbms_lob.freetemporary(l_blob);
                dbms_lob.freetemporary(l_clob);
                update gom_wf_task_instance
                set
                    wf_flag_task_step = 1,
                    wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. Please see attached error report for details'
                where
                    wf_task_instance_id = p_instance_id;

            end if;

        else
            l_step := 'Processing generation error logic..';
            dbms_lob.converttoblob(
                dest_lob     => l_blob,
                src_clob     => l_clob,
                amount       => dbms_lob.lobmaxsize,
                dest_offset  => l_dest_offset,
                src_offset   => l_source_offset,
                blob_csid    => dbms_lob.default_csid,
                lang_context => l_lang_context,
                warning      => l_warning
            );

            l_filename := 'GENERATION_ERRORS_SUBMISSION_'
                          || l_master_id
                          || '_v'
                          || gom_current_prec_revision(l_master_id)
                          || '_'
                          || nvl(l_sender_identifier, 'MISSING_SENDER')
                          || '_'
                          || nvl(l_receiver_identifier, 'MISSING_RECEIVER')
                          || '.log';

            l_object := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                        || '/'
                        || get_unique_key(l_attach_to_master_id, l_attach_to_master_revision)
                        || '/'
                        || l_filename;

            gom_add_attachment(
                p_master_id            => l_attach_to_master_id,
                p_revision             => l_attach_to_master_revision,
                p_object_store_ref_key => l_object,
                p_filename             => l_filename,
                p_title                => l_filename,
                p_description          => 'Error report',
                p_author               => 'GOM_GENERATE_REPORTS',
                p_comments             => '',
                p_related_narrative    => '',
                p_blob                 => l_blob,
                p_id                   => l_id
            );

            dbms_lob.freetemporary(l_blob);
            dbms_lob.freetemporary(l_clob);
            update gom_wf_task_instance
            set
                wf_flag_task_step = 1,
                wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. Please see attached error report for details'
            where
                wf_task_instance_id = p_instance_id;

            halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GENERATE_REPORTS', 4,
                                     'ERROR: GOM_GENERATE_REPORTS - Unable to process report for submission '
                                     || l_master_id
                                     || '. Please make sure that the submission has a valid report type and reporting destination including sender- and receiver identfiers populated, and make sure the ICSR product is coded.'
                                     );

        end if;   
    -- No receiver identifier  
    else
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. Please make sure to select a reporting destination. '
        where
            wf_task_instance_id = p_instance_id;

    end if;

exception
    when others then
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_GENERATE_REPORTS: Report generation failed. For details on the errors, please see the general application log.'
        where
            wf_task_instance_id = p_instance_id;

        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GENERATE_REPORTS', 4,
                                 'ERROR: GOM_GENERATE_REPORTS - Error processesing record at this step: '
                                 || l_step
                                 || '. '
                                 || l_master_id
                                 || ' '
                                 || sqlerrm
                                 || ' at '
                                 || $$plsql_line);

end;
/


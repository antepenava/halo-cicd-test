-- liquibase formatted sql
-- changeset HALO:1764324924726 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_device_data_insert_call.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_device_data_insert_call.sql:null:e49736d46d16bc3b466983572a9f8c507ec9a8b0:create

create or replace procedure halo.gom_device_data_insert_call (
    p_json_text      clob,
    p_new_master_id  out number,
    p_attachmenturls out clob,
    p_status         out varchar2
) as /******************************************************************************************************   
   File Name            : GOM_DEVICE_DATA_INSERT_CALL.sql   
   Purpose              : Creates a MIR record based on the provided MIR form input 
   Input                : MIR XML data as CLOB    
   Modified by          : Version 1, 16-09-2021, Peter Stroyer Pallesen 
   Version 1.1 29-11-2021, Peter Stroyer Pallesen, Added MIR/FSCA split check based on root node. 
   Version 1.2 07-12-2021, PSP, Added import of source file JIRA HLP-336 
   Version 1.3 11-12-2021, PSP, Changed to use workflow task routing instead of Workflow 
   Version 1.4 19-12-2021, PSP, Added priority call 
   Version 1.5 25-01-2022, SG , Added Documents to Devices
   Version 1.6 24-03-2022, PG , Excluded Source XML File Presigned URL from response
   Version 1.7 25-03-2022, PG , Added a check for not generating presigned URLs for migration
   Version 1.8 07-04-2022, PG , Added import of all custom fields
   Version 1.9 18-04-2022, PG , Updated code for document metadata linking to case. 
   Version 1.10, 06-06-2022 PSP, Removed ref. to TESTING table
   Version 1.11 10-06-2022 PG , Updated for linking to Parent ID if passed in JSON. Mainly for batch incidents for PSR and SAE.
           2.0   2022/07/04 DAL  Made it legible to mortal humans.  Formatting change only.
           2.1   2022/07/04 DAL  Moved custom tag ingestion to MIR_IMPORT_XML + MIR_FSCA_IMPORT_XML.
           2.2   2022/07/20 DAL  HLP-1807: WF_ID was hardcoded to null for FSCA, now set to l_wf_id
           2.3   2022/08/02 PSP  Added Other type mapping (JIRA-HLP-1299). This is used for MHRA More type mapping but is generic and can be used to map any type when a reportType is provided in the MIR
           2.4   2022/08/09 MG   updated source XML attachments HLP-1805
	       2.5   2022/08/09 AJ   HLP-1886 FSCA linkage to MIR
		   2.6   2022/08/22 MG   HLP-1685 Added case status
		   2.7   2022/09/14 AJ   HLP-1886 Removed FSCA linkage to MIR section and moved to GOM_CREATE_FSCA_LINK
		   2.8	 2022/09/22 PG	 HLP-2405 Defer automator calls by replacing a code section with a core HALO procedure SDB_WF_NEW_TASK_INSTANCE
           2.9   2022/09/25 PSP  https://insife.atlassian.net/browse/HLP-2405 - Disabled priority calculation on intake
           3.0   2022/11/01 PG   JIRA HLP -2613 and HLP -2666
		   3.1   2022/11/02 PG   JIRA HLP -2666 Saved echoinc (duplicate icident) in master comments
		   3.2   2022/11/15 PG   JIRA HLP -2823 Commented pstatus=lstatus to avoid sending status for successful import
           3.3   2022/11/18 PSP  JIRA HLP - 2819 Removed tagging with "MIR" as this is handled by configurable auto-keywords (kept FSCA tag)
		   3.4	 2022/11/24 PG	 JIRA HLP-2935   Added incident number to log table
		   3.5   2022/12/29 AJ   HLP-3104 Save the attachement in case of failure.
		   3.6   2025/03/19 prai CUST-1587 Replaced attach_rec.name with attach_rec.title for P_TITLE
           3.7   2025/06/05 DH   CUST-1792 Added GOM_REDUCE_BYTE clob for xml and to send the case to negative ack wf if it fails

******************************************************************************************************/
    l_device_pk                number;
    l_xml_doc                  clob;
    l_doc                      clob;
    l_halo_wf_task_id          number;
    l_errorstring              varchar2(30000);
    l_target_wf_task_id_mir    number := gom_get_common_profile_value('Device intake MIR', 'Workflow Task ID');
    l_target_wf_task_id_fsca   number := gom_get_common_profile_value('Device intake FSCA', 'Workflow Task ID');
    l_target_type_id_mir       number := gom_get_common_profile_value('Device intake MIR', 'Type ID');
    l_target_type_id_mir_other number := gom_get_common_profile_value('Device intake MIR', 'Type ID - Other');
    l_target_type_id_fsca      number := gom_get_common_profile_value('Device intake FSCA', 'Type ID');
    l_new_master_id            number;
    l_xml_doc_url              varchar2(4000);
    l_process_id               number;
    l_destination_master_id    number;
    l_record_prefix            varchar2(255) := gom_get_common_profile_value('Device intake module', 'Record prefix');
    l_source_case_number       varchar2(4000);
    l_reporttype               varchar2(10) := null;
    l_reporttype_mir           varchar2(10) := 'incident'; -- Tag used to identify the type of report 
    l_reporttype_fsca          varchar2(10) := 'fsca'; -- Tag used to identify the type of report 
    l_reporttypeother          varchar2(1000);
    l_wf_latest_task_id        number;
    l_status                   varchar2(1000) := null;
    l_source_report_date       varchar2(1000);
    l_temp                     number;
    l_s3folder                 varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER');
    l_sourcefile_id            number;
    l_id                       number;
    l_new_task_id              number;
    l_wf_task_instance_id      number;
    l_wf_id                    number;
    l_wf_fsca_id               number;
    l_attachmenturls           clob;
    l_mir_migration            varchar2(100) := '/incident/custom/IsMigration';
    l_fsca_migration           varchar2(100) := '/fsca/custom/IsMigration';
    l_echoinc_incident         varchar2(50);
    l_workflow_status          varchar2(20);
    l_is_migration             number := 0;
    l_parent_master_id         number;
    p_master_id                number;
    p_revision                 number;
    l_incident_num             varchar2(50);
    proc_failed exception;
begin
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));  
   -- Get URL and Parent Master of this case from input json 
    begin
        select
            url,
            parent_master_id
        into
            l_xml_doc_url,
            l_parent_master_id
        from
            json_table ( p_json_text, '$' null on error
                columns (
                    url varchar2 path '$.URL',
                    parent_master_id number path '$.parent_master_id'
                )
            );

    exception
        when others then
            l_status := 'Unable to retrieve the URL or parent master attribute of the API input file.  Unhandled exception: '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_DEVICE_DATA_INSERT_CALL', 4,
                                     l_status);
            p_status := l_status;
            raise proc_failed;
    end; 
   -- Get source case number (Device) 
    l_source_case_number := null;
    if l_xml_doc_url is null then
        l_status := 'No XML file found / no URL present - please provide a valid URL for the Device report file. I.e. {"URL":"https:/my-presigned-XML-url"}'
        ;
        halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_DEVICE_DATA_INSERT_CALL', 4,
                                 l_status);
        p_status := l_status;
        raise proc_failed;
    end if;

    l_status := 'Download document from URL ..'; 
   -- Load XML document from URL 
    l_doc := gom_download_url_object_clob(p_object_url => l_xml_doc_url);
    l_xml_doc := gom_reduce_xml_clob(l_doc);
   -- MIR 
    l_status := 'Checking if file is a MIR..';
    select
        existsnode(
            xmltype(l_xml_doc),
            l_reporttype_mir
        )
    into l_temp
    from
        dual; 
   -- Other report types.. (this uses the switch Device intake MIR > Type ID - Other)
    begin
        select
            xt."reportType"
        into l_reporttypeother
        from
            dual,
            xmltable ( '/incident/admin_info'
                    passing xmltype(l_xml_doc)
                columns
                    "reportType" varchar2(1000) path 'reportType'
            ) xt;

    exception
        when others then
            l_reporttypeother := null;
    end;

    if length(l_reporttypeother) > 0 then
        l_target_type_id_mir := l_target_type_id_mir_other;
    end if;
    if l_temp = 1 then
        begin
            l_reporttype := l_reporttype_mir;
            select
                nvl(xt."mfrRef", xt."ncaReportNo"),
                xt."ncaReportNo"
            into
                l_source_case_number,
                l_incident_num
            from
                dual,
                xmltable ( '/incident/admin_info'
                        passing xmltype(l_xml_doc)
                    columns
                        "mfrRef" varchar2(4000) path 'mfrRef',
                        "ncaReportNo" varchar2(4000) path 'ncaReportNo'
                ) xt;
            --Check for migration
            select
                existsnode(
                    xmltype(l_xml_doc),
                    l_mir_migration
                )
            into l_is_migration
            from
                dual;
			--Get duplicate incident id for MIR migration record
            if l_is_migration = 1 then
                begin
                    select
                        xt."echoInc"
                    into l_echoinc_incident
                    from
                        dual,
                        xmltable ( '/incident/admin_info'
                                passing xmltype(l_xml_doc)
                            columns
                                "echoInc" varchar2(1000) path 'echoInc'
                        ) xt;

                exception
                    when others then
                        l_echoinc_incident := null;
                end;
            end if;

            begin
                select
                    case
                        when xt."status" = 'Closed' then
                            1
                        else
                            null
                    end
                into l_workflow_status
                from
                    dual,
                    xmltable ( '/incident/custom'
                            passing xmltype(l_xml_doc)
                        columns
                            "status" varchar2(1000) path 'Status'
                    ) xt;

            exception
                when others then
                    l_workflow_status := null;
            end;

        exception
            when others then
                l_source_case_number := null;
        end;
    end if; 
   -- FSCA 
    l_status := 'Checking if file is an FSCA..';
    select
        existsnode(
            xmltype(l_xml_doc),
            l_reporttype_fsca
        )
    into l_temp
    from
        dual;

    if
        l_reporttype is null
        and l_temp = 1
    then
        begin
            l_reporttype := l_reporttype_fsca;
            select
                xt."ncaReportNo",
                xt."reportDate"
            into
                l_source_case_number,
                l_source_report_date
            from
                dual,
                xmltable ( '/fsca/summary'
                        passing xmltype(l_xml_doc)
                    columns
                        "ncaReportNo" varchar2(4000) path 'ncaReportNo',
                        "reportDate" varchar2(4000) path 'reportDate'
                ) xt;

            l_incident_num := l_source_case_number;
         --Check for migration
            select
                existsnode(
                    xmltype(l_xml_doc),
                    l_fsca_migration
                )
            into l_is_migration
            from
                dual;

            begin
                select
                    case
                        when xt."status" = 'Closed' then
                            1
                        else
                            null
                    end
                into l_workflow_status
                from
                    dual,
                    xmltable ( '/fsca/custom'
                            passing xmltype(l_xml_doc)
                        columns
                            "status" varchar2(1000) path 'Status'
                    ) xt;

            exception
                when others then
                    l_workflow_status := null;
            end;

        exception
            when others then
                l_source_case_number := null;
                l_source_report_date := null;
        end;
    end if; 
   -- Get destination organization (sender) 
    l_destination_master_id := 0; 
   /* Logic needed to be defined */ 
/*Why are we doing this again?
   IF l_xml_doc_URL IS NULL THEN  
      l_status := 'No XML file found / no URL present - please provide a valid URL for the Device report file';
      HALO_DB_LOGGER.WRITE_LOG ('DEVICE', 'HALO', NULL, 'GOM_DEVICE_DATA_INSERT_CALL', 4, l_status); 
      p_status := l_status; 
      RETURN;    
   END IF; 
*/
   -- Add branching logic here to import different Device report forms 
    if l_reporttype = l_reporttype_mir then
        l_status := 'Importing MIR..';
        if l_target_wf_task_id_mir is null then
            l_status := 'No target workflow is configured. Please check MIR Device intake > Workflow Task ID';
            halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_DEVICE_DATA_INSERT_CALL', 4,
                                     l_status);
            p_status := l_status;
            raise proc_failed;
        end if;

        begin
            select
                wf_coreprocess
            into l_process_id
            from
                gom_wf
            where
                wf_id in (
                    select
                        wf_id
                    from
                        gom_wf_tasks
                    where
                        wf_task_id = l_target_wf_task_id_mir
                );

        exception
            when others then
                l_status := 'Unable to find the core process ID for workflow ID ' || l_target_wf_task_id_mir;
                halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_DEVICE_DATA_INSERT_CALL', 4,
                                         l_status);
                p_status := l_status;
                raise proc_failed;
        end;

        select
            wf_id
        into l_wf_id
        from
            gom_wf_tasks
        where
            wf_task_id = l_target_wf_task_id_mir;

        select
            wf_id
        into l_wf_fsca_id
        from
            gom_wf_tasks
        where
            wf_task_id = l_target_wf_task_id_fsca; 
      -- Create master record 
        gom_create_new_record(
            p_parent_id      => l_parent_master_id,
            p_wf_coreprocess => l_process_id,
            p_org_dest_id    => l_destination_master_id,
            p_orgentity_id   => null,
            p_territory_id   => null,
            p_product_id     => null,
            p_title          => l_record_prefix || l_source_case_number,
            p_master_url     => l_source_case_number,
            p_wf_id          => l_wf_id,
            p_description    => null,
            p_type           => l_target_type_id_mir,
            p_comments       =>
                        case
                            when l_echoinc_incident is not null then
                                'Duplicate Incident:' || l_echoinc_incident
                            else
                                null
                        end,
            p_new_record     => l_new_master_id,
            p_schedule       => 0,
            p_wf_task_id     => null
        );    
      -- Import device (MIR) 
        begin
            l_device_pk := mir_import_xml.import_mir(
                p_xml       => l_xml_doc,
                p_master_id => l_new_master_id,
                p_revision  => 1
            );
        exception
            when others then
		 
		             --Negative ACK / Failed Device Incidents
                update gom_process_master
                set
                    master_wf_id = 2315,
                    master_workflow_complete = 1
                where
                        master_id = l_new_master_id
                    and revision = 1;

                gom_add_attachment(
                    p_master_id            => l_new_master_id,
                    p_revision             => 1,
                    p_object_store_ref_key => l_s3folder
                                              || '/'
                                              || get_unique_key(l_new_master_id)
                                              || '/'
                                              || l_record_prefix
                                              || nvl(
                        replace(l_source_case_number, '/', '_'),
                        l_new_master_id
                    )
                                              || '.XML',
                    p_filename             => l_record_prefix
                                  || nvl(
                        replace(l_source_case_number, '/', '_'),
                        l_new_master_id
                    )
                                  || '.XML',
                    p_title                => l_record_prefix
                               || nvl(l_source_case_number, l_new_master_id)
                               || '.XML',
                    p_description          => null,
                    p_author               => '',
                    p_comments             => 'Source file',
                    p_related_narrative    => '',
                    p_blob                 => clob_to_blob(l_xml_doc),
                    p_id                   => l_sourcefile_id
                );

                gom_add_keywords(
                    p_master_id => l_new_master_id,
                    p_keyword   => 'Import Error (MIR)',
                    p_context   => 'TAG',
                    p_update    => 1
                );

                l_status := 'Unable to import the MIR report for master ID '
                            || l_new_master_id
                            || '.'
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_DEVICE_DATA_INSERT_CALL', 4,
                                         l_status);
                p_status := l_status;
                raise proc_failed;
        end; 
	/*
      -- Schedule workflow  
      IF l_target_wf_task_id_MIR IS NOT NULL THEN 
         GOM_WF_NEW_TASK_INSTANCE_INTAKE
         (  
            p_task_id => l_target_wf_task_id_MIR,  
            p_master_id => l_new_master_id,  
            p_revision => 1, 
            p_instance_id_out => l_wf_task_instance_id
         ); 
      END IF; 
	*/
        sdb_wf_new_task_instance(
            task_id           => l_target_wf_task_id_mir,
            workflow_id       => l_wf_id,
            processrecord_id  => l_new_master_id,
            prec_revision     => 1,
            v_instance_id_out => l_wf_task_instance_id,
            p_run_automations => 0
        );																																																																
      -- Return parameters 
        p_new_master_id := l_new_master_id;
        l_status := 'Device case (MIR) successfully processed: ' || p_new_master_id;
    elsif l_reporttype = l_reporttype_fsca then
        l_status := 'Importing FSCA..';
        if l_target_wf_task_id_fsca is null then
            l_status := 'No target workflow is configured. Please check MIR Device intake > Workflow Task ID';
            halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_DEVICE_DATA_INSERT_CALL', 4,
                                     l_status);
            p_status := l_status;
            raise proc_failed;
        end if;

        begin
            select
                wf_coreprocess
            into l_process_id
            from
                gom_wf
            where
                wf_id in (
                    select
                        wf_id
                    from
                        gom_wf_tasks
                    where
                        wf_task_id = l_target_wf_task_id_fsca
                );

        exception
            when others then
                l_status := 'Unable to find the core process ID for workflow ID '
                            || l_target_wf_task_id_fsca
                            || ': '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_DEVICE_DATA_INSERT_CALL', 4,
                                         l_status);
                p_status := l_status;
                raise proc_failed;
        end;

        select
            wf_id
        into l_wf_id
        from
            gom_wf_tasks
        where
            wf_task_id = l_target_wf_task_id_fsca; 
      -- Create master record 
        gom_create_new_record(
            p_parent_id      => l_parent_master_id,
            p_wf_coreprocess => l_process_id,
            p_org_dest_id    => l_destination_master_id,
            p_orgentity_id   => null,
            p_territory_id   => null,
            p_product_id     => null,
            p_title          => l_record_prefix
                       || ' '
                       || l_source_case_number,
            p_master_url     => l_source_case_number,
            p_wf_id          => l_wf_id,   -- DL: HLP-1807: Was null, now set to l_wf_id    
            p_description    => null,
            p_type           => l_target_type_id_fsca,
            p_comments       => null,
            p_new_record     => l_new_master_id,
            p_schedule       => 0,
            p_wf_task_id     => null
        );    
      -- Import device (FSCA) 
        begin
            l_device_pk := mir_fsca_import_xml.import_mir_fsca(
                p_xml       => l_xml_doc,
                p_master_id => l_new_master_id,
                p_revision  => 1
            );

            null;
        exception
            when others then
		             --Negative ACK / Failed Device Incidents
                update gom_process_master
                set
                    master_wf_id = 2315,
                    master_workflow_complete = 1
                where
                        master_id = l_new_master_id
                    and revision = 1;

                gom_add_attachment(
                    p_master_id            => l_new_master_id,
                    p_revision             => 1,
                    p_object_store_ref_key => l_s3folder
                                              || '/'
                                              || get_unique_key(l_new_master_id)
                                              || '/'
                                              || l_record_prefix
                                              || nvl(
                        replace(l_source_case_number, '/', '_'),
                        l_new_master_id
                    )
                                              || '.XML',
                    p_filename             => l_record_prefix
                                  || nvl(
                        replace(l_source_case_number, '/', '_'),
                        l_new_master_id
                    )
                                  || '.XML',
                    p_title                => l_record_prefix
                               || nvl(l_source_case_number, l_new_master_id)
                               || '.XML',
                    p_description          => null,
                    p_author               => '',
                    p_comments             => 'Source file',
                    p_related_narrative    => '',
                    p_blob                 => clob_to_blob(l_xml_doc),
                    p_id                   => l_sourcefile_id
                );

                gom_add_keywords(
                    p_master_id => l_new_master_id,
                    p_keyword   => 'Import Error (FSCA)',
                    p_context   => 'TAG',
                    p_update    => 1
                );

                l_status := 'Unable to import the FSCA report for master ID: '
                            || l_new_master_id
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_DEVICE_DATA_INSERT_CALL', 4,
                                         l_status);
                p_status := l_status;
                raise proc_failed;
        end; 
      -- FSCA records are tagged with this hardcoded logic. For MIR, we tag using configurable auto-keywords  
        gom_add_keywords(
            p_master_id => l_new_master_id,
            p_keyword   => 'FSCA',
            p_context   => 'TAG',
            p_update    => 1
        ); 
	/*
      -- Schedule workflow  
      IF l_target_wf_task_id_FSCA IS NOT NULL THEN 
         GOM_WF_NEW_TASK_INSTANCE_INTAKE
         (  
            p_task_id => l_target_wf_task_id_FSCA,  
            p_master_id => l_new_master_id,  
            p_revision => 1, 
            p_instance_id_out => l_wf_task_instance_id
         ); 
      END IF; 
	*/
        sdb_wf_new_task_instance(
            task_id           => l_target_wf_task_id_fsca,
            workflow_id       => l_wf_id,
            processrecord_id  => l_new_master_id,
            prec_revision     => 1,
            v_instance_id_out => l_wf_task_instance_id,
            p_run_automations => 0
        );																																																																
      -- Return parameters 
        p_new_master_id := l_new_master_id;
        l_status := 'Device case (FSCA) successfully processed: ' || p_new_master_id;
    else
        l_status := 'Unable to determine the report type - please provide a valid Device format file (FSCA / MIR). ' || l_status;
        halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_DEVICE_DATA_INSERT_CALL', 4,
                                 'Other error: '
                                 || l_status
                                 || '. XML URL: '
                                 || l_xml_doc_url);

        p_status := l_status;
        raise proc_failed;
    end if; 
   /* Disabled - https://insife.atlassian.net/browse/HLP-2405 */
   -- Calculate priority 
   -- GOM_CALCULATE_PRIORITY (p_master_id => l_new_master_id); 
   -- Download original source file and upload to HALO 
    begin
        if l_xml_doc is not null then
            gom_add_attachment(
                p_master_id            => l_new_master_id,
                p_revision             => 1,
                p_object_store_ref_key => l_s3folder
                                          || '/'
                                          || get_unique_key(l_new_master_id)
                                          || '/'
                                          || l_record_prefix
                                          || nvl(
                    replace(l_source_case_number, '/', '_'),
                    l_new_master_id
                )
                                          || '.XML',
                p_filename             => l_record_prefix
                              || nvl(
                    replace(l_source_case_number, '/', '_'),
                    l_new_master_id
                )
                              || '.XML',
                p_title                => l_record_prefix
                           || nvl(l_source_case_number, l_new_master_id)
                           || '.XML',
                p_description          => null,
                p_author               => '',
                p_comments             => 'Source file',
                p_related_narrative    => '',
                p_blob                 => clob_to_blob(l_xml_doc),
                p_id                   => l_sourcefile_id
            );

        end if;
    exception
        when others then
            halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_DEVICE_DATA_INSERT_CALL', 4,
                                     'Failed to upload source file for Case ID: '
                                     || l_source_case_number
                                     || '. '
                                     || sqlerrm);
    end;  
   --Added on 25-Jan-2022 
   -- Attach documents in Devices 
    begin
        for attach_rec in (
            select
                *
            from
                json_table ( p_json_text, '$.attachments[*]' null on error
                    columns (
                        id varchar2 path '$.id',
                        name varchar2 path '$.name',
                        title varchar2 path '$.title',
                        type varchar2 path '$.type',
                        comments varchar2 path '$.comments'
                    )
                )
        ) loop
            gom_add_attachment(
                p_master_id            => l_new_master_id,
                p_revision             => 1,
                p_object_store_ref_key => l_s3folder
                                          || '/'
                                          || get_unique_key(l_new_master_id)
                                          || '/'
                                          || attach_rec.id
                                          || '_'
                                          || attach_rec.name,
                p_filename             => attach_rec.id
                              || '_'
                              || attach_rec.name,           
			--P_TITLE                => attach_rec.name,
                p_title                => attach_rec.title,
                p_description          => attach_rec.id,
                p_author               => '',
                p_comments             => attach_rec.comments,
                p_related_narrative    => '',
                p_blob                 => null,
                p_id                   => l_id
            );
        end loop;

        if l_is_migration = 0 then
            begin
                select
                    json_object(
                        'attachmentURLs' value json_arrayagg(
                            json_object(
                                'id' value description,
                                        'url' value gom_s3_presigned_url(
                                    p_object       => object_store_ref_key,
                                    p_strip_quotes => 1,
                                    p_type         => 'POST'
                                )
                            returning clob)
                        returning clob)
                    returning clob)
                into l_attachmenturls
                from
                    gom_attachment
                where
                        master_id = l_new_master_id
                    and id <> l_sourcefile_id
                    and revision = 1;

            exception
                when others then
                    halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_DEVICE_DATA_INSERT_CALL', 4,
                                             'Failed to Generate Attachment attachmentURLs' || l_status);
            end;

        else
            begin
                update gom_process_master
                set
                    master_workflow_complete = l_workflow_status,
                    master_approved_revision = 1
                where
                        master_id = l_new_master_id
                    and revision = 1;

                select
                    gom_wf_latest_task_inst_id(l_new_master_id)
                into l_wf_latest_task_id
                from
                    dual;

                begin
                    gom_wf_instance_allcomplete(l_wf_latest_task_id);
                exception
                    when others then
                        halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_DEVICE_DATA_INSERT_CALL', 4,
                                                 'Failed to update gom_wf_task_instance table' || l_status);
                end;

            exception
                when others then
                    halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_DEVICE_DATA_INSERT_CALL', 4,
                                             'Failed to update master workflow complete status' || l_status);
            end;
        end if;

    exception
        when others then
            halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_DEVICE_DATA_INSERT_CALL', 4,
                                     'Failed to attach documents for Case ID: '
                                     || l_source_case_number
                                     || '. '
                                     || sqlerrm);
    end;

    halo_db_logger.write_log('DEVICE', 'HALO', null, 'GOM_DEVICE_DATA_INSERT_CALL', 2,
                             'Completed processing ' || l_status);

    if l_is_migration = 1 then
        gom_device_import_log_proc(
            p_batch_id      => 1,
            p_inc_number    => l_incident_num,
            p_version       => 1,
            p_master_id     => l_new_master_id,
            p_revision      => 1,
            p_import_status => 'PASS',
            p_error_message => l_status,
            p_version_json  => null,
            p_doc_json      => p_json_text
        );
    end if;
	--p_status := l_status;
    p_attachmenturls := nvl(l_attachmenturls, 'No response');
exception
    when proc_failed then
        halo_db_logger.write_log('DEVICE',
                                 'HALO',
                                 null,
                                 'GOM_DEVICE_DATA_INSERT_CALL',
                                 4,
                                 'Unhandled exception: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());

        p_status := l_status
                    || '. '
                    || sqlerrm;
        if l_is_migration = 1 then
            gom_device_import_log_proc(
                p_batch_id      => 1,
                p_inc_number    => l_incident_num,
                p_version       => 1,
                p_master_id     => nvl(l_new_master_id, 0),
                p_revision      => 1,
                p_import_status => 'FAIL',
                p_error_message => l_status,
                p_version_json  => null,
                p_doc_json      => p_json_text
            );
        end if;

    when others then
        halo_db_logger.write_log('DEVICE',
                                 'HALO',
                                 null,
                                 'GOM_DEVICE_DATA_INSERT_CALL',
                                 4,
                                 'Unhandled exception: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());

        p_status := 'Unable to import device report - Please make sure to provide input as a presigned URL. I.e. {"URL":"https:/my-presigned-XML-url"}'
                    || l_status
                    || '. '
                    || sqlerrm;
        if l_is_migration = 1 then
            gom_device_import_log_proc(
                p_batch_id      => 1,
                p_inc_number    => l_incident_num,
                p_version       => 1,
                p_master_id     => nvl(l_new_master_id, 0),
                p_revision      => 1,
                p_import_status => 'FAIL',
                p_error_message => l_status,
                p_version_json  => null,
                p_doc_json      => p_json_text
            );
        end if;

end gom_device_data_insert_call;
/


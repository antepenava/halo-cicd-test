-- liquibase formatted sql
-- changeset HALO:1764246476959 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_device_trend_data_insert_call.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_device_trend_data_insert_call.sql:null:f79f0e801b14df93b54fa09ccb428a8e85b74e34:create

create or replace procedure halo.gom_device_trend_data_insert_call (
    p_input_json     clob,
    p_master_id      out number,
    p_attachmenturls out clob,
    p_status         out varchar2
) as 
/******************************************************************************************************   
  File Name            : GOM_DEVICE_TREND_DATA_INSERT_CALL.sql   
  Purpose              : Creates a TREND record based on the source
  Input                : JSON payload as CLOB    
  Modified by          :Version 1.4 01-11-2022 MG Added trend fields from migration(JIRA HLP-2674)
                        Version 1.3.1 22-08-2022 MG Removed record type (JIRA HLP-2086)
                        Version 1.3. 08-08-2022 Wf Id hardcoding removed
                        Version 1.2, 05-08-2022 PSP, Added call to calculate tags
                        Version 1.1, 17-05-2022 Mitanshu "Added condition for migration code"  
                        Version 1, 26-04-2022, Praveen Gupta 
                        
******************************************************************************************************/  
--l_target_wf_task_id NUMBER := GOM_GET_COMMON_PROFILE_VALUE('Device intake SAE', 'Workflow Task ID'); --Check for TREND workflow.

    v_parent_master_id        integer;
    l_trend_count             number;
    l_process_id              number;
    l_wf_id                   integer;
    v_new_master_id           number;
    l_attachmenturls          clob;
    v_instance_id_out         number;
    l_status                  varchar2(4000);
    l_id                      number;
    l_s3folder                varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER');
    l_record_prefix           varchar2(255) := gom_get_common_profile_value('Device intake module', 'Record prefix');
    l_wf_name                 varchar2(100) := gom_get_common_profile_value('DEVICE WORKFLOW', 'TREND_BATCH');
    v_mfr_reporter_details_pk number;
    v_schedule_task           integer;
    v_master_wf_complete      integer;
    l_xml_doc_url             varchar2(4000);
    l_device_pk               number;
    l_xml_doc                 clob;
    l_filename                varchar2(250);
    l_migration_flag          integer := 0;
    v_trend_record_type       integer;
begin
    begin
        select
            wf_id,
            wf_coreprocess
        into
            l_wf_id,
            l_process_id
        from
            gom_wf
        where
            wf_name = l_wf_name;

    exception
        when others then
            l_status := 'Failed to Access WF_ID'
                        || l_status
                        || '. '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_TREND_DATA_INSERT_CALL', 4,
                                     l_status);
            p_status := l_status;
            return;
    end;

    for trend_rec in (
        select
            *
        from
            json_table ( p_input_json, '$.report'
                columns (
                    migrationflag integer path '$.migrationFlag',
                    reportdate varchar2 ( 20 ) path '$.reportDate',
                    reporterorgname varchar2 ( 255 ) path '$.reporterOrgName',
                    reportercontactpersonfirstname varchar2 ( 255 ) path '$.reporterContactPersonFirstName',
                    reportercontactpersonsecondname varchar2 ( 255 ) path '$.reporterContactPersonSecondName',
                    reporterorgemailaddress varchar2 ( 255 ) path '$.reporterOrgEmailAddress',
                    reporttype number path '$.reportType',
                    adverseeventdatefrom varchar2 ( 20 ) path '$.adverseEventDateFrom',
                    adversefromdateformat varchar2 ( 10 ) path '$.adversefromdateformat',
                    adverseeventdateto varchar2 ( 20 ) path '$.adverseEventDateTo',
                    adversetodateformat varchar2 ( 10 ) path '$.adversetodateformat',
                    ncareportno varchar2 ( 100 ) path '$.ncaReportNo',
                    mfrref varchar2 ( 250 ) path '$.mfrRef',
                    nomenclaturecode varchar2 ( 250 ) path '$.nomenclatureCode',
                    modelnum varchar2 ( 100 ) path '$.modelNum',
                    imdrfcodechoice1 varchar2 ( 100 ) path '$.imdrfCodeChoice1',
                    imdrfclinicalcodechoice1 varchar2 ( 100 ) path '$.imdrfClinicalCodeChoice1',
                    imdrfhealthcodechoice1 varchar2 ( 100 ) path '$.imdrfHealthCodeChoice1',
                    trdateident varchar2 ( 100 ) path '$.trDateIdent',
                    trnarrative varchar2 ( 4000 ) path '$.trNarrative',
                    trtriglev varchar2 ( 100 ) path '$.trTrigLev',
                    trsubbef varchar2 ( 100 ) path '$.trSubBef',
                    trwhichca varchar2 ( 100 ) path '$.trWhichCA',
                    trtimeper varchar2 ( 100 ) path '$.trTimePer'
                )
            )
    ) loop
        begin --Check if TREND ID exists
            l_migration_flag := trend_rec.migrationflag;
            select
                count(*)
            into l_trend_count
            from
                trend_batch
            where
                nca_report_num = trend_rec.ncareportno;

            if l_trend_count > 0 then
                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_TREND_DATA_INSERT_CALL', 4,
                                         'ncaReportNo: '
                                         || trend_rec.ncareportno
                                         || ' already exists.');

                select
                    min(master_id)
                into v_parent_master_id
                from
                    trend_batch
                where
                    nca_report_num = trend_rec.ncareportno;

            end if;

        end;

        begin --START gom_process_master new record
            gom_create_new_record(
                p_parent_id      => v_parent_master_id,
                p_wf_coreprocess => l_process_id,
                p_org_dest_id    => null, --l_destination_master_id,   
                p_orgentity_id   => null,
                p_territory_id   => null,
                p_product_id     => null,
                p_title          => trend_rec.ncareportno, -- Added the only report number we can update it   
                p_master_url     => trend_rec.ncareportno,
                p_wf_id          => l_wf_id,    --Confirm workflow for trend
                p_description    => null,
                p_type           => null, --trend_rec.reportType TREND record type
                p_comments       => null,
                p_new_record     => v_new_master_id,
                p_schedule       => 1,
                p_wf_task_id     => null
            );

            p_master_id := v_new_master_id;
        exception
            when others then
                l_status := 'master ID: '
                            || v_new_master_id
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_TREND_DATA_INSERT_CALL', 4,
                                         l_status);
                p_status := l_status;
                return;
        end; --FINISH gom_process_master new record
        --Migration TREND records shall be closed.
        if l_migration_flag = 1 then
            update gom_process_master
            set
                master_workflow_complete = 1
            where
                master_id = v_new_master_id;

            begin
                insert into mir_trend (
                    master_id,
                    revision,
                    identified_date,
                    desc_narrative,
                    est_trigger_level,
                    subm_individually_flag,
                    subm_to_ncas_details,
                    analysis_time_period
                ) values ( v_new_master_id,
                           1,
                           to_date(trend_rec.trdateident, 'yyyymmdd'),
                           trend_rec.trnarrative,
                           trend_rec.trtriglev,
                           decode(trend_rec.trsubbef, 'Yes', 1, 'No', 0),
                           trend_rec.trwhichca,
                           trend_rec.trtimeper );

            exception
                when others then
                    l_status := 'Failed to insert data in MIR_TREND table for TREND ID: '
                                || trend_rec.ncareportno
                                || '. '
                                || sqlerrm
                                || chr(13)
                                || chr(10)
                                || dbms_utility.format_error_backtrace();

                    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_TREND_DATA_INSERT_CALL', 4,
                                             l_status);
                    p_status := l_status;
                    return;
            end;

        end if;

        begin --START BATCH ENTRY
            insert into trend_batch (
                master_id,
                revision,
                report_date,
                org_name,
                contact_first_name,
                contact_last_name,
                contact_email,
                report_type,
                adverse_event_from_date,
                adverse_event_from_date_format,
                adverse_event_to_date,
                adverse_event_to_date_format,
                nca_report_num,
                mfr_ref_num,
                nomenclature_code,
                model_num,
                imdrf_code_choice1,
                imdrf_clinical_code_choice1,
                imdrf_health_code_choice1
            ) values ( v_new_master_id,
                       1,
                       to_date(trend_rec.reportdate, 'yyyymmdd'),
                       trend_rec.reporterorgname,
                       trend_rec.reportercontactpersonfirstname,
                       trend_rec.reportercontactpersonsecondname,
                       trend_rec.reporterorgemailaddress,
                       trend_rec.reporttype,
                       to_date(trend_rec.adverseeventdatefrom, 'yyyymmdd'),
                       trend_rec.adversefromdateformat,
                       to_date(trend_rec.adverseeventdateto, 'yyyymmdd'),
                       trend_rec.adversetodateformat,
                       trend_rec.ncareportno,
                       trend_rec.mfrref,
                       trend_rec.nomenclaturecode,
                       trend_rec.modelnum,
                       trend_rec.imdrfcodechoice1,
                       trend_rec.imdrfclinicalcodechoice1,
                       trend_rec.imdrfhealthcodechoice1 );

        exception
            when others then
                l_status := 'Failed to insert data in TREND_BATCH table for TREND ID: '
                            || trend_rec.ncareportno
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_TREND_DATA_INSERT_CALL', 4,
                                         l_status);
                p_status := l_status;
                return;
        end; --END BATCH ENTRY
    end loop;

    begin --Start gom_attachment entry
        for attach_rec in (
            select
                *
            from
                json_table ( to_clob(p_input_json), '$.attachments[*]'
                    columns (
                        id varchar2 path '$.id',
                        name varchar2 path '$.name',
                        title varchar2 path '$.title',
                        type varchar2 path '$.type',
                        comments varchar2 path '$.comments'
                    )
                )
        ) loop
            if l_migration_flag = 1 then
                l_filename := attach_rec.id
                              || '_'
                              || attach_rec.name;
            else
                l_filename := attach_rec.name;
            end if;

            gom_add_attachment(
                p_master_id            => v_new_master_id,
                p_revision             => 1,
                p_object_store_ref_key => l_s3folder
                                          || '/'
                                          || get_unique_key(v_new_master_id)
                                          || '/'
                                          || l_filename,
                p_filename             => l_filename,
                p_title                => attach_rec.name,
                p_description          => attach_rec.id,
                p_author               => attach_rec.type,
                p_comments             => attach_rec.comments,
                p_related_narrative    => '',
                p_blob                 => null,
                p_id                   => l_id
            );

        end loop;
    exception
        when others then
            l_status := 'Failed to attach documents for document ID: '
                        || l_id
                        || '. '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_TREND_DATA_INSERT_CALL', 4,
                                     l_status);
            p_status := l_status;
            return;
    end; --End GOM_ATTACHMENT entry  
    begin
        if l_migration_flag = 1 then
            p_attachmenturls := null;
        else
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
                    master_id = v_new_master_id
                and revision = 1;

            p_attachmenturls := l_attachmenturls;
        end if;
    exception
        when others then
            l_status := 'Failed to Generate attachmentURLs'
                        || l_status
                        || '. '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_TREND_DATA_INSERT_CALL', 4,
                                     l_status);
            p_status := l_status;
            return;
    end;
        -- Run tags if configured on the first step  
    gom_execute_tags(
        p_master_id  => v_new_master_id,
        p_wf_task_id => gom_wf_current_task_id(v_new_master_id)
    );
exception
    when others then
        halo_db_logger.write_log('REST',
                                 'HALO',
                                 null,
                                 'GOM_DEVICE_TREND_DATA_INSERT_CALL',
                                 4,
                                 'Unhandled exception: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());

        p_status := l_status;
        return;
end gom_device_trend_data_insert_call;
/


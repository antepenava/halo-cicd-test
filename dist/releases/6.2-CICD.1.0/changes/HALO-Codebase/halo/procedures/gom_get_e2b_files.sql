-- liquibase formatted sql
-- changeset HALO:1764246489401 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_get_e2b_files.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_get_e2b_files.sql:null:efeca8b2da954c93dafb1eda8b08693d46907404:create

create or replace procedure halo.gom_get_e2b_files (
    p_filename varchar2 default null,
    p_ack_xml  clob default null
) is 
------------------------------------------------ 
-- Purpose:            Download E2B ACK and E2B files from S3 into the HALO staging area (acks are linked to the corresponding submission records. E2Bs are added in the configured intake workflow)
-- Input/Output:       Configured via the S3 Gateway System configuration switches 
-- Changes:            1.0, 2020-08-10 Created (PSP) HALO 2.3 
--                     2.0, 2020-11-18 PSP Updated to avoid continous update of submission record when ack processing fails.
--                     3.0, 2022-02-01 PSP, HALO 4.0 Updated to import E2B files (R3) via the S3 in-folder also used for ACKS
--                     3.1, 2022-05-19 PSP, Resolved bug in attachment upload for acknowledgements. Removed legacy call to insert into gom_blobs
--                     3.2, 2022-06-13 PSP, Sanitized error handling and variable resetting for loops. Updated loop to top if excessive files are processed (max 500 per iteration), minor ack import update - JIRA HLP-1429
--                     3.3, 2023-05-06 PSP, Updated to support direct API calls (for ACK / E2B ingestion) https://insife.atlassian.net/browse/HLP-4814 
--                     3.4, 2023-07-04 PSP, Made input parameters optional https://insife.atlassian.net/browse/HLP-4814 
--                     3.5, 2023-08-09 VK,  Updated R2 parser to match the DTD
--                     3.6, 2024-03-28 PSP, HLP-8548, When retrieving ICSRs, the workflow is now started AFTER attachment XNL files
------------------------------------------------  

    l_binarydoc           blob;
    l_e2b_infolder        varchar2(500) := gom_get_common_profile_value('S3 Gateway', 'INFOLDER');
    l_e2b_infolder_backup varchar2(500) := gom_get_common_profile_value('S3 Gateway', 'INFOLDER')
                                           || '/BACKUP';
    l_e2b_bucket          varchar2(500) := gom_get_common_profile_value('S3 Gateway', 'Bucket');
    l_intake_wf_id        number := gom_get_common_profile_value('S3 Gateway', 'Default Intake Workflow ID');
    l_s3folder            varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER');
    l_atttype             varchar2(100) := gom_get_common_profile_value('Attachments', 'Attachment storage type');
    l_master_id           number;
    l_attachment_id       number;
    l_error               clob;
    l_no_of_reports       number := 0;
    l_exists              number;
    l_url                 varchar2(4000);
    l_xml_record_id       number;
    l_ack_status_code     varchar2(1000);
    l_message_num         varchar2(100);
    l_submission_id       number;
    l_message             varchar2(4000);
    l_received            varchar2(50);
    l_submission_revision number;
    l_fda_dtd             varchar2(500) := '<!DOCTYPE ichicsrack SYSTEM "https://www.accessdata.fda.gov/xml/icsrack-xml-v1.1.dtd">';
    l_ema_dtd             varchar2(500) := '<!DOCTYPE ichicsrack SYSTEM "http://eudravigilance.ema.europa.eu/dtd/ichicsrack11xml.dtd">'
    ;
    l_fda2_dtd            varchar2(500) := '<!DOCTYPE ichicsrack SYSTEM "https://www.accessdata.fda.gov/xml/icsrack-xml-v1.0.dtd">';
    l_hc_dtd              varchar2(500) := '<!DOCTYPE ichicsrack SYSTEM "https://eudravigilance.ema.europa.eu/dtd/ichicsrack11xml.dtd">'
    ;
    l_spec_chars          varchar2(10) := '';
    l_key                 varchar2(4000);
    l_label               varchar2(4000);
    l_api_call            number :=
        case
            when p_ack_xml is not null then
                1
            else
                0
        end;
    l_new_instance_id     number;
begin
    gom_set_session_tz();
    -- Get attachments  

    if
        l_e2b_infolder is null
        and l_api_call = 0
    then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 4,
                                 'ERROR: GOM_GET_E2B_FILES - Niether a folder is configured nor ACK API is configured for incoming E2B files.'
                                 );
    elsif
        l_e2b_bucket is null
        and l_api_call = 0
    then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 4,
                                 'ERROR: GOM_GET_E2B_FILES - Neither a storage "Bucket" is configured nor ACK API is configured for E2B files.'
                                 );
    else -- All good 

        dbms_lob.createtemporary(l_binarydoc, false);
        loop 
            -- Stop if 500 reports are processed (to avoid never-ending-loops in case something goes wrong and stops reports from being deleted from the in-folder)
            if l_no_of_reports > 500 then
                exit;
            end if;
            l_binarydoc := empty_blob();
            l_master_id := null;
            l_attachment_id := null;
            l_error := null;
            l_exists := null;
            l_url := null;
            l_xml_record_id := null;
            l_ack_status_code := null;
            l_message_num := null;
            l_submission_id := null;
            l_message := null;
            l_received := null;
            l_submission_revision := null;
            l_spec_chars := '';
            l_label := null;
            l_key := null;
            l_ack_status_code := null;
            if
                l_api_call = 0
                and nvl(l_atttype, '-') != 'On premise'
            then
				-- Get pending files one at a time
                begin
                    select
                        key,
                        get_filename(key) label
                    into
                        l_key,
                        l_label
                    from
                        (
                            select
                                xt."Key" key
                            from
                                dual,
                                xmltable ( xmlnamespaces ( default 'http://s3.amazonaws.com/doc/2006-03-01/' ),
                                'ListBucketResult/Contents'
                                        passing ( sys.xmltype.createxml(gom_s3_listobjects(l_e2b_infolder || '/', l_e2b_bucket)) )
                                    columns
                                        "Key" varchar2(4000) path 'Key'
                                ) xt
                            where
                                instr(
                                    upper(xt."Key"),
                                    '.XML'
                                ) > 0
                                or instr(
                                    upper(xt."Key"),
                                    '.ACK'
                                ) > 0
                        )             -- Only include XML/ACK files 
                    where
                            rownum = 1
                        and key is not null;

                exception
                    when no_data_found then
                        exit;
                end;

                select
                    count(1)
                into l_exists
                from
                    gom_e2br3_ack_imp_queue
                where
                    xml_file_name = l_label;

                begin
                    l_url := gom_s3_presigned_url(
                        p_object       => l_key,
                        p_strip_quotes => 1,
                        p_type         => 'GET',
                        p_bucket       => l_e2b_bucket
                    );

                    l_binarydoc := gom_download_url_object_blob(p_object_url => l_url);
                exception
                    when others then
                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 4,
                                                 'ERROR: GOM_GET_E2B_FILES - Error downloading file from submission record'
                                                 || l_key
                                                 || ' to '
                                                 || l_e2b_infolder
                                                 || ', '
                                                 || sqlerrm);
                end;

            else -- Get information from received xml through API. 
                halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 1,
                                         'INFO: GOM_GET_E2B_FILES - processing API call for ' || p_filename);

                begin
                    l_key := p_filename;
                    l_label := p_filename;
                    l_url := 'Received through API';
                    l_binarydoc := clob_to_blob(p_ack_xml);
                    l_exists := 0; -- API calls - this file will never exist in the queue table
                exception
                    when others then
                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 4,
                                                 'ERROR: GOM_GET_E2B_FILES - Error converting from clob to blob from submission record'
                                                 || l_key
                                                 || ' to '
                                                 || l_e2b_infolder
                                                 || ', '
                                                 || sqlerrm);

                        exit;
                end;

            end if;

            -- This section finds the file type to determine appropriate intake method and target
            if l_binarydoc is not null then
                halo_db_logger.write_log('Core',
                                         'HALO',
                                         null,
                                         'GOM_GET_E2B_FILES',
                                         2,
                                         'INFO: GOM_GET_E2B_FILES - file downloaded (size '
                                         || dbms_lob.getlength(l_binarydoc)
                                         || ')');

                begin
                    if l_exists > 0 then
                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 2,
                                                 'INFO: GOM_GET_E2B_FILES - '
                                                 || l_label
                                                 || ' already exists - updating existing record');

                        update gom_e2br3_ack_imp_queue
                        set
                            xml_data = replace(
                                replace(
                                    replace(
                                        replace(
                                            replace(
                                                to_clob(l_binarydoc),
                                                l_fda_dtd,
                                                ''
                                            ),
                                            l_ema_dtd,
                                            ''
                                        ),
                                        l_fda2_dtd,
                                        ''
                                    ),
                                    l_hc_dtd,
                                    ''
                                ),
                                l_spec_chars,
                                ''
                            ),
                            xml_load_date = current_date
                        where
                            xml_file_name = l_label
                        returning xml_record_id into l_xml_record_id;

                    else
                        gom_write_log('INFO: GOM_GET_E2B_FILES - '
                                      || l_label
                                      || ' new file received - ' || l_url);
                        insert into gom_e2br3_ack_imp_queue (
                            xml_record_id,
                            xml_file_name,
                            xml_data,
                            xml_load_date
                        ) values ( seq_xml_record_id.nextval,
                                   l_label,
                                   replace(
                                       replace(
                                           replace(
                                               replace(
                                                   to_clob(l_binarydoc),
                                                   l_fda_dtd,
                                                   ''
                                               ),
                                               l_ema_dtd,
                                               ''
                                           ),
                                           l_fda2_dtd,
                                           ''
                                       ),
                                       l_hc_dtd,
                                       ''
                                   ),
                                   current_date ) returning xml_record_id into l_xml_record_id;

                    end if;

                exception
                    when others then
                        l_error := 'Error inserting file into staging table';
                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 4,
                                                 'ERROR: GOM_GET_E2B_FILES - Error inserting XML file into staging table. '
                                                 || l_key
                                                 || sqlerrm);

                end; 

                -- Parse the content - assume R3 ACK (submission record ID)
                begin
                    select
                        b1.message_num,
                        b1.ack_code,
                        nvl(b1.ack_message, b1.ack_message_batch),
                        xml_load_date
                    into
                        l_message_num,
                        l_ack_status_code,
                        l_message,
                        l_received
                    from
                        gom_e2br3_ack_imp_queue imp,
                        xmltable ( xmlnamespaces ( 'urn:hl7-org:v3' as "xa" ),
                        '/xa:MCCI_IN200101UV01'
                                passing xmltype(imp.xml_data)
                            columns
                                message_num varchar2(100) path 'xa:acknowledgement/xa:targetBatch/xa:id[@root="2.16.840.1.113883.3.989.2.1.3.22"]/@extension'
                                ,
                                ack_code varchar2(60) path 'xa:acknowledgement/@typeCode',
                                ack_message_batch varchar2(4000) path 'xa:acknowledgement/xa:acknowledgementDetail/xa:text',
                                ack_message varchar2(4000) path 'xa:MCCI_IN000002UV01[1]/xa:acknowledgement/xa:acknowledgementDetail/xa:text'
                                ,  -- First occurence - HALO never sends messages in batches
                                ack_received varchar2(30) path 'xa:creationTime/@value'
                        )                       b1
                    where
                        imp.xml_record_id = l_xml_record_id;

                    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 2,
                                             'INFO: GOM_GET_E2B_FILES - parsed as R3 ACK'
                                             || l_key
                                             || ' - Message Number: '
                                             || l_message_num
                                             || '. Ack Code: '
                                             || l_ack_status_code);

                exception
                    when others then
                        null;
                end;

                if l_ack_status_code is null then
                    begin -- Parse as R2 ACK
                        select
                            b1.message_num,
                            nvl(b1.ack_code, b1.ack_trans_code),
                            nvl(b1.ack_message, ack_error),
                            xml_load_date
                        into
                            l_message_num,
                            l_ack_status_code,
                            l_message,
                            l_received
                        from
                            gom_e2br3_ack_imp_queue imp,
                            xmltable ( '*'
                                    passing xmltype(imp.xml_data)
                                columns
                                    message_num varchar2(100) path '/ichicsrack/acknowledgment/messageacknowledgment/icsrmessagenumb'
                                    ,
                                    ack_code varchar2(60) path '/ichicsrack/acknowledgment/reportacknowledgment/reportacknowledgmentcode'
                                    ,
                                    ack_message varchar2(4000) path '/ichicsrack/acknowledgment/reportacknowledgment/errormessagecomment'
                                    ,
                                    ack_received varchar2(30) path '/ichicsrack/acknowledgment/reportacknowledgment/receiptdate',
                                    ack_trans_code varchar2(500) path '/ichicsrack/acknowledgment/messageacknowledgment/transmissionacknowledgmentcode'
                                    ,
                                    ack_error varchar2(500) path '/ichicsrack/acknowledgment/messageacknowledgment/parsingerrormessage'
                            )                       b1
                        where
                            imp.xml_record_id = l_xml_record_id;

                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 2,
                                                 'INFO: GOM_GET_E2B_FILES - Parsed as R2 ACK'
                                                 || l_key
                                                 || ' - Message Number: '
                                                 || l_message_num
                                                 || '. Ack Code: '
                                                 || l_ack_status_code);

                    exception
                        when others then
                            null;
                    end;
                end if;

                if l_ack_status_code is null then
                    -- Create new intake record (NOT ACK) and attach the received file
                    gom_create_new_record(
                        p_parent_id      => null,
                        p_wf_coreprocess => 1,
                        p_org_dest_id    => null,
                        p_orgentity_id   => null,
                        p_territory_id   => null,
                        p_product_id     => null,
                        p_title          => 'Filedrop intake ('
                                   || l_label
                                   || ')',
                        p_master_url     => null,
                        p_wf_id          => l_intake_wf_id,
                        p_description    => null,
                        p_type           => null,
                        p_comments       => null,
                        p_new_record     => l_master_id,
                        p_schedule       => 0,
                        p_wf_task_id     => gom_get_first_wf_task_id(l_intake_wf_id)
                    );

                    gom_add_attachment(
                        p_master_id            => l_master_id,
                        p_revision             => 1,
                        p_object_store_ref_key => l_s3folder
                                                  || '/'
                                                  || get_unique_key(l_master_id)
                                                  || '/'
                                                  || nvl(l_label, l_master_id)
                                                  || '.XML',
                        p_filename             => nvl(l_label, l_master_id)
                                      || '.XML',
                        p_title                => nvl(l_label, l_master_id)
                                   || '.XML',
                        p_description          => null,
                        p_author               => '',
                        p_comments             => 'Source file from E2B intake folder',
                        p_related_narrative    => '',
                        p_blob                 => l_binarydoc,
                        p_id                   => l_attachment_id
                    ); 

                             -- Start workflow   
                    sdb_wf_new_task_instance(
                        workflow_id       => l_intake_wf_id,
                        task_id           => gom_get_first_wf_task_id(l_intake_wf_id),
                        processrecord_id  => l_master_id,
                        prec_revision     => 1,
                        notes             => null,
                        v_instance_id_out => l_new_instance_id
                    );

                    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 2,
                                             'INFO: GOM_GET_E2B_FILES - Imported '
                                             || l_label
                                             || ' into '
                                             || l_master_id
                                             || '. ');

                elsif l_ack_status_code is not null then 
                        -- Get Submission ID (instance ID is used for message numbers in HALO)
                    begin
                        select
                            wf_task_processrecordid
                        into l_submission_id
                        from
                            gom_wf_task_instance
                        where
                            wf_task_instance_id = l_message_num;

                    exception
                        when others then
                            halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 4,
                                                     'ERROR: GOM_GET_E2B_FILES - Unable to find a matching submission record for message number ' || l_message_num
                                                     );

                            l_error := 'Error finding submission record';
                    end;

                    if l_submission_id is not null then
                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 2,
                                                 'INFO: GOM_GET_E2B_FILES - Ack code found ('
                                                 || l_ack_status_code
                                                 || ')');

                        l_submission_revision := gom_current_prec_revision(l_submission_id);

                            -- upload to s3 - l_submission_id
                        gom_add_attachment(
                            p_master_id            => l_submission_id,
                            p_revision             => 1,
                            p_object_store_ref_key => l_s3folder
                                                      || '/'
                                                      || get_unique_key(l_submission_id, l_submission_revision)
                                                      || '/'
                                                      || nvl(l_label, l_master_id),
                            p_filename             => nvl(l_label, l_submission_id),
                            p_title                => nvl(l_label, l_submission_id),
                            p_description          => 'Business Acknowledgment',
                            p_author               => '',
                            p_comments             => null,
                            p_related_narrative    => '',
                            p_blob                 => l_binarydoc,
                            p_id                   => l_attachment_id
                        ); 

                            -- Update submission details form
                        update gom_process_child
                        set
                            child_char255_5 = l_received, -- Received
                            child_char255_6 = l_ack_status_code, -- Status
                            child_char4000_1 = l_message  -- Message
                        where
                                page_id = 116
                            and child_revision = l_submission_revision
                            and child_id = l_submission_id;

                            -- Make sure that failure flags are cleared to make sure the new ack. is processed by the ACK processing automation
                        update gom_wf_task_instance
                        set
                            wf_flag_task_step = 0
                        where
                                wf_task_processrecordid = l_submission_id
                            and process_record_revision = l_submission_revision
                            and wf_task_instance_completed = 0;

                    else
                        -- Failed - leave the file in the S3 folder
                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 4,
                                                 'ERROR: GOM_GET_E2B_FILES - Failed to process the ack file ' || l_label);
                    end if;

                end if;

                -- Finalize and cleanup / backup

                begin
                    if l_api_call = 0 then

                           --   UPLOAD l_binarydoc to backupfolder
                        gom_upload_s3_object_blob(
                            p_blobfile   => l_binarydoc,
                            p_filename   => to_char(current_date, 'YYYYMMDD_HH24MISS')
                                          || '_'
                                          || l_label,
                            p_folder     => l_e2b_infolder_backup || '/',
                            p_bucketname => l_e2b_bucket
                        );

                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 2,
                                                 'INFO: GOM_GET_E2B_FILES - Remove file from infolder - ' || l_key);

                        gom_delete_s3_object(
                            p_object_key => l_key,
                            p_bucket     => l_e2b_bucket
                        );
                    end if;

                    update gom_e2br3_ack_imp_queue
                    set
                        subm_master_id = l_submission_id,
                        processed = current_date
                    where
                        xml_record_id = l_xml_record_id;

                exception
                    when others then
                        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 4,
                                                 'ERROR: GOM_GET_E2B_FILES - Error moving file from infolder to BACKUP '
                                                 || l_key
                                                 || sqlerrm);
                end;

            end if;

            l_no_of_reports := l_no_of_reports + 1; 

            -- For API calls just move on - we only process one at a time
            if l_api_call = 1 then
                exit;
            end if;
        end loop;

    end if;

    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 2,
                             'INFO: GOM_GET_E2B_FILES - Processed '
                             || l_no_of_reports
                             || ' file from '
                             || l_e2b_bucket
                             || '/'
                             || l_e2b_infolder);

exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_E2B_FILES', 4,
                                 'ERROR: GOM_GET_E2B_FILES - Error processing incoming E2B file / ACK ' || sqlerrm);
end;
/


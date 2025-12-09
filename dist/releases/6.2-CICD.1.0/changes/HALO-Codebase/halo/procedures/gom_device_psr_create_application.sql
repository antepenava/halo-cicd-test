-- liquibase formatted sql
-- changeset HALO:1764246476227 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_device_psr_create_application.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_device_psr_create_application.sql:null:c87f292a9b6d11789ad16d8e46f0201633924b5c:create

create or replace procedure halo.gom_device_psr_create_application (
    p_input_json     clob,
    p_master_id      out number,
    p_attachmenturls out clob,
    p_status         out varchar2
) as 
/******************************************************************************************************   
  File Name            : GOM_DEVICE_PSR_CREATE_APPLICATION.sql   
  Purpose              : Creates a PSR approval or migration record based on the source
  Input                : JSON payload as CLOB    
  Change History
  Version 1.5, 11-OCT-2022, Praveen Gupta HLP-2522
  Version 1.4, 07-10-2022, Praveen Gupta HLP-2488
  Version 1.3, 05-08-2022 Mitanshu Removed Hardcoded Wf_name and update JSON import structures 
  Version 1.2, 17-05-2022 Mitanshu "Added condition for migration case"
  Version 1.1 12-05-2022, Anupam Gupta   "Attachment type is considered for differential document processing"
  Version 1, 12-04-2022, Praveen Gupta 
******************************************************************************************************/  
--l_target_wf_task_id NUMBER := GOM_GET_COMMON_PROFILE_VALUE('Device intake PSR', 'Workflow Task ID'); --Check for PSR workflow.
    l_psr_count               integer;
    l_wf_id                   integer;
    l_process_id              number;
    v_new_master_id           number;
    l_attachmenturls          clob;
    v_instance_id_out         number;
    l_status                  varchar2(4000);
    l_id                      number;
    l_s3folder                varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER');
    l_record_prefix           varchar2(255) := gom_get_common_profile_value('Device intake module', 'Record prefix');
    l_wf_name                 varchar2(100) := gom_get_common_profile_value('DEVICE WORKFLOW', 'PSR_APPROVAL');
    v_mfr_reporter_details_pk number;
    v_schedule_task           integer;
    v_psr_status              integer;
    v_psr_record_type         integer := 1;
    v_master_wf_complete      integer;
    l_xml_doc_url             varchar2(4000);
    l_device_pk               number;
    l_xml_doc                 clob;
    l_filename                varchar2(250);
    l_migration_flag          integer := 0;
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

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_APPLICATION', 4,
                                     l_status);
            p_status := l_status;
            return;
    end;

    for psr_rec in (
        select
            *
        from
            json_table ( p_input_json, '$.report'
                columns (
                    reportdate varchar2 ( 22 ) path '$.reportDate',
                    psrtype number path '$.psrType',
                    psrid varchar2 ( 50 ) path '$.psrId',
                    adverseeventdatefrom date path '$.adverseEventDateFrom', --NOT USED HERE
                    adverseeventdateto date path '$.adverseEventDateTo', --NOT USED HERE
                    reportercontactpersonfirstname varchar2 ( 100 ) path '$.reporterContactPersonFirstName',
                    reportercontactpersonsecondname varchar2 ( 100 ) path '$.reporterContactPersonSecondName',
                    reporterorgemailaddress varchar2 ( 100 ) path '$.reporterOrgEmailAddress',
                    nomenclaturecode number path '$.nomenclatureCode',
                    modelnum varchar2 ( 300 ) path '$.modelNum',
                    mfrname varchar2 ( 100 ) path '$.mfrName',
                    status number path '$.status',
                    approvaldatefrom varchar2 ( 22 ) path '$.approvalDateFrom',
                    approvaldateto varchar2 ( 22 ) path '$.approvalDateTo'
                )
            )
    ) loop
        begin --Check if PSR ID exists
            select
                count(*)
            into l_psr_count
            from
                psr_approval
            where
                psr_identifier = psr_rec.psrid;

            if l_psr_count > 0 then
                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_APPLICATION', 4,
                                         'PSR ID: '
                                         || psr_rec.psrid
                                         || ' approval already in place.');

                l_status := 'PSR ID: '
                            || psr_rec.psrid
                            || ' approval already in place.';
                p_status := l_status;
                return;
            end if;

        end;
		--Migration records shall have psrType=4. These will be marked complete.
        if psr_rec.psrtype = 4 then
            l_migration_flag := 1;
            v_schedule_task := 0;
            v_master_wf_complete := 1;
        else
            l_migration_flag := 0;
            v_schedule_task := 1;
            v_master_wf_complete := 0;
        end if;

        begin --START gom_process_master new record
            gom_create_new_record(
                p_parent_id      => null,
                p_wf_coreprocess => l_process_id,
                p_org_dest_id    => null, --l_destination_master_id,   
                p_orgentity_id   => null,
                p_territory_id   => null,
                p_product_id     => null,
                p_title          => l_record_prefix || psr_rec.psrid,
                p_master_url     => psr_rec.psrid,
                p_wf_id          => l_wf_id,
                p_description    => null,
                p_type           => null, --v_psr_record_type, --Need to replace with actual PSR record type
                p_comments       => null,
                p_new_record     => v_new_master_id,
                p_schedule       => v_schedule_task,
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

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_APPLICATION', 4,
                                         l_status);
                p_status := l_status;
                return;
        end; --FINISH gom_process_master new record
		--Migration PSR records shall be closed.
		/*
		IF l_migration_flag = 1 THEN
			UPDATE GOM_PROCESS_MASTER SET MASTER_WORKFLOW_COMPLETE=1 WHERE MASTER_ID=v_new_master_id;
		END IF;
		*/
            --Import MIR part for manufacturer and other details
            --As per discussion with MHRA, there will be no PSR migration. PSR will come through integration only.
			/*
			IF l_migration_flag = 1 THEN
				BEGIN
					BEGIN 
						SELECT URL INTO l_xml_doc_URL FROM 
							JSON_TABLE(p_input_JSON, '$' NULL ON ERROR  
								COLUMNS ( URL  VARCHAR2  PATH   '$.URL' ) 
							); 
						EXCEPTION 
						  WHEN OTHERS THEN 
							  HALO_DB_LOGGER.WRITE_LOG ('REST', 'HALO', NULL, 'GOM_DEVICE_PSR_CREATE APPLICATION', 4, 'Unable to retrieve the URL attribute of the API input file.  Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE()); 
							  RETURN;     
					END; 
					IF l_xml_doc_URL IS NULL THEN  
						l_status := 'No XML file found / no URL present - please provide a valid URL for the Device report file. I.e. {"URL":"https:/my-presigned-XML-url"}';    
						HALO_DB_LOGGER.WRITE_LOG ('REST', 'HALO', NULL, 'GOM_DEVICE_PSR_CREATE APPLICATION', 4, 'No XML file found / no URL present - please provide a valid URL for the Device report file'); 
						p_status := l_status; 
						RETURN;    
					END IF; 
					-- Load XML document from URL 
					l_xml_doc := GOM_DOWNLOAD_URL_OBJECT_CLOB(p_object_url => l_xml_doc_URL); 
					BEGIN
						l_device_pk := MIR_IMPORT_XML.IMPORT_MIR (p_XML => l_xml_doc, p_Master_ID => v_new_master_id, p_Revision => 1);  
						EXCEPTION WHEN OTHERS THEN 
							l_status:= 'PSR Integration: Unable to import manufacturer and reporter details for PSR ID: ' || psr_rec.psrId || '. ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE();
							HALO_DB_LOGGER.WRITE_LOG ('REST', 'HALO', NULL, 'GOM_DEVICE_PSR_CREATE APPLICATION', 4, l_status ); 
							p_status := l_status; 
							RETURN; 
					END;
				END;
            ELSE*/
        begin --START REPORTER DETAILS
            insert into mir_reporter_details (
                mir_reporter_details_id,
                org_name,
                contact_first_name,
                contact_last_name,
                email_address,
                mir_reporter_details_type_id,
                created_date
            ) values ( seq_mir_reporter_details_pk.nextval,
                       psr_rec.mfrname,
                       psr_rec.reportercontactpersonfirstname,
                       psr_rec.reportercontactpersonsecondname,
                       psr_rec.reporterorgemailaddress,
                       1, --Manufacturer
                       systimestamp ) returning mir_reporter_details_id into v_mfr_reporter_details_pk;

        exception
            when others then
                l_status := 'PSR Integration: Failed to insert data in MIR_REPORTER_DETAILS table for PSR ID: '
                            || psr_rec.psrid
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_APPLICATION', 4,
                                         l_status);
                p_status := l_status;
                return;
        end; --END REPORTER DETAILS
        begin
            insert into mir_contact_info_reporter (
                master_id,
                revision,
                mir_contact_info_reporter_id,
                mir_contact_info_auth_rep_details_id,
                mir_contact_info_mfr_rep_details_id,
                mir_contact_info_other_rep_details_id,
                status_reporter,
                mir_reporter_details_type_id,
                other_reporter_type_text
            ) values ( v_new_master_id,
                       1,
                       seq_mir_contact_info_reporter_pk.nextval,
                       null,
                       v_mfr_reporter_details_pk,
                       null,
                       'Manufacturer',
                       1,
                       null );

        exception
            when others then
                l_status := 'PSR Integration: Failed to insert data in MIR_CONTACT_INFO_REPORTER table for PSR ID: '
                            || psr_rec.psrid
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_APPLICATION', 4,
                                         l_status);
                p_status := l_status;
                return;
        end;
			/*END IF;*/
        begin --START APPROVAL ENTRY
            insert into psr_approval (
                psr_identifier,
                master_id,
                revision,
                approval_status,
                approval_start_date,
                approval_end_date,
                gmdn_code,
                report_date,
                created_date,
                model_num,
                mir_reporter_details_id
            ) values ( psr_rec.psrid,
                       v_new_master_id,
                       1,
                       psr_rec.status,
					--DECODE(psr_rec.status,1,'Approved', 2,'Rejected',3, 'Closed',null),
                       to_date(psr_rec.approvaldatefrom, 'yyyymmdd'),
                       to_date(psr_rec.approvaldateto, 'yyyymmdd'),
                       psr_rec.nomenclaturecode,
                       to_date(psr_rec.reportdate, 'yyyymmdd'),
                       systimestamp,
                       psr_rec.modelnum,
                       v_mfr_reporter_details_pk );

        exception
            when others then
                l_status := 'Failed to insert data in PSR_APPROVAL table for PSR ID: '
                            || psr_rec.psrid
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_APPLICATION', 4,
                                         l_status);
                p_status := l_status;
                return;
        end; --END APPROVAL ENTRY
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

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_APPLICATION', 4,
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
            l_status := 'Failed to Generate Attachment attachmentURLs'
                        || l_status
                        || '. '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_APPLICATION', 4,
                                     l_status);
            p_status := l_status;
            return;
    end;

exception
    when others then
        halo_db_logger.write_log('REST',
                                 'HALO',
                                 null,
                                 'GOM_DEVICE_PSR_CREATE_APPLICATION',
                                 4,
                                 'Unhandled exception: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());

        p_status := l_status;
        return;
end gom_device_psr_create_application;
/


-- liquibase formatted sql
-- changeset HALO:1764246476397 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_device_psr_create_batch.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_device_psr_create_batch.sql:null:1c2e634551a22674657a5c9b8e09567c1d964d4b:create

create or replace procedure halo.gom_device_psr_create_batch (
    p_input_json     clob,
    p_master_id      out number,
    p_attachmenturls out clob,
    p_status         out varchar2
) as 
/******************************************************************************************************   
  File Name            : GOM_DEVICE_PSR_CREATE_BATCH.sql   
  Purpose              : Creates PSR batch records
  Input                : JSON payload as CLOB    
  Change History
  Version 1.0, 12-04-2022, Praveen Gupta
  Version 1.1, 07-OCT-2022, Praveen Gupta HLP-2488
  Version 1.2, 11-OCT-2022, Praveen Gupta HLP-2522
******************************************************************************************************/ 
--l_target_wf_id NUMBER := GOM_GET_COMMON_PROFILE_VALUE('Device intake PSR', 'Workflow ID'); --Check for PSR workflow.
    l_psr_count               number;
    l_process_id              number;
    v_new_master_id           number;
    l_attachmenturls          clob;
    v_instance_id_out         number;
    l_status                  varchar2(4000);
    l_id                      number;
    l_s3folder                varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER');
    l_record_prefix           varchar2(255) := gom_get_common_profile_value('Device intake module', 'Record prefix');
    l_wf_name                 varchar2(100) := gom_get_common_profile_value('DEVICE WORKFLOW', 'PSR_BATCH');
    v_mfr_reporter_details_pk number;
    v_parent_master_id        number;
    l_filename                varchar2(250);
    l_migration_flag          integer := 0;
    l_wf_id                   integer;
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

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_BATCH', 4,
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
                    reportdate date path '$.reportDate',
                    psrtype number path '$.psrType',
                    psrid varchar2 ( 50 ) path '$.psrId',
                    adverseeventdatefrom date path '$.adverseEventDateFrom',
                    adverseeventdateto date path '$.adverseEventDateTo',
                    reportercontactpersonfirstname varchar2 ( 255 ) path '$.reporterContactPersonFirstName',
                    reportercontactpersonsecondname varchar2 ( 255 ) path '$.reporterContactPersonSecondName',
                    reporterorgemailaddress varchar2 ( 500 ) path '$.reporterOrgEmailAddress',
                    nomenclaturecode number path '$.nomenclatureCode',
                    modelnum varchar2 ( 300 ) path '$.modelNum',
                    mfrname varchar2 ( 255 ) path '$.mfrName',
                    status number path '$.status',
                    approvaldatefrom date path '$.approvalDateFrom',
                    approvaldateto date path '$.approvalDateTo'
                )
            )
    ) loop
        begin
            select
                count(*)
            into v_parent_master_id
            from
                psr_approval
            where
                    psr_identifier = psr_rec.psrid
                and approval_status = 2; --Check if an approved PSR exists
            if v_parent_master_id > 0 then
                select
                    master_id
                into v_parent_master_id
                from
                    psr_approval
                where
                        psr_identifier = psr_rec.psrid
                    and approval_status = 2; --Check if an approved PSR exists
            else
                l_status := 'PSR ID: '
                            || psr_rec.psrid
                            || ' does not have any approved PSR in system.';
                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_BATCH', 4,
                                         l_status);
                p_status := l_status;
                p_master_id := 0;
                return;
            end if;
            --START gom_process_master new record
            gom_create_new_record(
                p_parent_id      => v_parent_master_id,
                p_wf_coreprocess => 8,
                p_org_dest_id    => null, --l_destination_master_id,   
                p_orgentity_id   => null,
                p_territory_id   => null,
                p_product_id     => null,
                p_title          => l_record_prefix || psr_rec.psrid,
                p_master_url     => psr_rec.psrid,
                p_wf_id          => 2748,
                p_description    => null,
                p_type           => null, --psr_rec.psrId,  
                p_comments       => null,
                p_new_record     => v_new_master_id,
                p_schedule       => 1,
                p_wf_task_id     => null
            );

            p_master_id := v_new_master_id;
        exception
            when others then
                l_status := 'Master ID: '
                            || v_new_master_id
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_BATCH', 4,
                                         l_status);
                p_status := l_status;
                return;
        end; --FINISH gom_process_master new record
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
                       2,
                       systimestamp ) returning mir_reporter_details_id into v_mfr_reporter_details_pk;

        exception
            when others then
                l_status := 'Failed to insert data in MIR_REPORTER_DETAILS table for PSR ID: '
                            || psr_rec.psrid
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_BATCH', 4,
                                         l_status);
                p_status := l_status;
                return;
        end; --END REPORTER DETAILS
        begin --START CONTACT_INFO_REPORTER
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
                l_status := 'Failed to insert data in MIR_CONTACT_INFO_REPORTER table for PSR ID: '
                            || psr_rec.psrid
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_BATCH', 4,
                                         l_status);
                p_status := l_status;
                return;
        end; -- END CONTACT_INFO_REPORTER
        begin --START BATCH ENTRY
            insert into psr_batch (
                psr_identifier,
                master_id,
                revision,
                created_date,
                submission_date,
                ae_from_date,
                ae_to_date,
                contact_first_name,
                contact_last_name,
                contact_email,
                gmdn_code,
                model_num,
                manufacturer,
                mir_reporter_details_id
            ) values ( psr_rec.psrid,
                       v_new_master_id,
                       1,
                       systimestamp,
                       psr_rec.reportdate,
                       psr_rec.adverseeventdatefrom,
                       psr_rec.adverseeventdateto,
                       psr_rec.reportercontactpersonfirstname,
                       psr_rec.reportercontactpersonsecondname,
                       psr_rec.reporterorgemailaddress,
                       psr_rec.nomenclaturecode,
                       psr_rec.modelnum,
                       psr_rec.mfrname,
                       v_mfr_reporter_details_pk );

        exception
            when others then
                l_status := 'Failed to insert data in PSR_BATCH table for PSR ID: '
                            || psr_rec.psrid
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_BATCH', 4,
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

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_BATCH', 4,
                                     l_status);
            p_status := l_status;
            return;
    end; --End GOM_ATTACHMENT entry  
    begin --START PRE SIGNED URL GENERATION 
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
    exception
        when others then
            l_status := 'Failed to Generate Attachment attachmentURLs'
                        || l_status
                        || '. '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CREATE_BATCH', 4,
                                     l_status);
            p_status := l_status;
            return;
    end; -- END PRE SIGNED URL GENERATION
exception
    when others then
        halo_db_logger.write_log('REST',
                                 'HALO',
                                 null,
                                 'GOM_DEVICE_PSR_CREATE_BATCH',
                                 4,
                                 'Unhandled exception: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());

        p_status := l_status;
        return;
end gom_device_psr_create_batch;
/


-- liquibase formatted sql
-- changeset HALO:1764324915473 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_comm_data_insert_mig.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_comm_data_insert_mig.sql:null:57cffbed1c8607abc5d7ba935e981bac4d464cb2:create

create or replace procedure halo.gom_comm_data_insert_mig         /******************************************************************************************************************
        File Name     : GOM_COMM_DATA_INSERT_MIG
        Purpose       : To import JSON data to GOM_Notification
        Input         : JSON Format data
        Modified by   : Version 1, Mitanshu Gupta , Updated code for JIRA - 1459
                              1.1, Mitanshu Gupta , Updated gom_add_attachment insertion for JIRA - 2421
        ******************************************************************************************************************/ (
    p_json_text    in clob,
    p_batch_id     in number,
    p_batch_status out clob
) as

    v_json_text      clob;
    v_case_status    clob;
    v_batch_status   clob;
    l_status         clob;
    v_master_id      number;
    v_batch_id       number;
    v_errorstring    varchar2(2000);
    l_filename       varchar2(256);
    l_s3folder       varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER');
    l_wf_name_med    varchar2(200);
    l_wf_name_dev    varchar2(200);
    l_id             number;
    l_content        clob;
    v_doc_json       clob;
    l_incidentnumber varchar2(100);
    l_casetype       varchar2(20);
    l_wf_id          integer;
    l_comm_count     number;
    l_master_string  clob;
    l_counter        number := 0;
begin
    begin
        select
            gom_get_common_profile_value('Case Communication', 'MED_INC')
        into l_wf_name_med
        from
            dual;

    exception
        when no_data_found then
            l_status := 'Configuration not present for Medicine case Communication, under Case Communication parameter.'
                        || ''
                        || '. '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', '', 'GOM_COMM_DATA_INSERT_MIG', 4,
                                     l_status);
            return;
    end;

    begin
        select
            gom_get_common_profile_value('Case Communication', 'DEV_INC')
        into l_wf_name_dev
        from
            dual;

    exception
        when no_data_found then
            l_status := 'Configuration not present for  Device case Communication, under Case Communication parameter.'
                        || ''
                        || '. '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', '', 'GOM_COMM_DATA_INSERT_MIG', 4,
                                     l_status);
            return;
    end;

    v_json_text := p_json_text;
    v_batch_id := p_batch_id;
    v_batch_status := null;
    v_case_status := null;
    l_comm_count := 1;
    for comm_rec in (
        select
            *
        from
            json_table ( v_json_text, '$[*]'
                columns (
                    casetype varchar2 ( 20 ) path '$.caseType',
                    communicationid varchar2 ( 100 ) path '$.communicationId',
                    master_id number path '$.master_id',
                    masterversion number path '$.masterRevision',
                    sender varchar2 ( 3200 ) path '$.sender',
                    commcreated varchar2 ( 50 ) path '$.recipient',
                    copyto varchar2 ( 3200 ) path '$.copyTo',
                    blindcopyto varchar2 ( 50 ) path '$.blindCopyTo',
                    mailsubject varchar2 ( 3200 ) path '$.mailSubject',
                    senttimestamp varchar2 ( 50 ) path '$.sentTime',
                    mailbody clob path '$.mailBody',
                    communicationtype varchar2 ( 50 ) path '$.communicationType',
                    formtype varchar2 ( 50 ) path '$.formType',
                    duedate varchar2 ( 50 ) path '$.dueDate',
                    adrnumber varchar2 ( 50 ) path '$.ADR_NUMBER',
                    attachment clob format json path '$.attachments',
                    incidentnumber varchar2 ( 100 ) path '$.incidentNo'
                )
            )
    ) loop
        v_case_status := null;
        gom_e2br3_proc_icsr_json_import_log('INFO',
                                            'GOM_COMM_DATA_INSERT_MIG',
                                            'Inside Loop - '
                                            || dbms_lob.substr(comm_rec.casetype, 1, 5)
                                            || '...',
                                            'NA');

        begin
            if comm_rec.casetype = 'Medicine' then
                begin
                    select
                        wf_id
                    into l_wf_id
                    from
                        gom_wf
                    where
                        upper(wf_name) = upper(l_wf_name_med);

                exception
                    when no_data_found then
                        l_status := 'Configuration not present for Medicine case Communication, under workflow ID table.'
                                    || ''
                                    || '. '
                                    || sqlerrm
                                    || chr(13)
                                    || chr(10)
                                    || dbms_utility.format_error_backtrace();

                        halo_db_logger.write_log('REST', 'HALO', '', 'GOM_COMM_DATA_INSERT_MIG', 4,
                                                 l_status);
                        return;
                end;

                l_content := null;
            else
                begin
                    select
                        wf_id
                    into l_wf_id
                    from
                        gom_wf
                    where
                        upper(wf_name) = upper(l_wf_name_dev);

                exception
                    when no_data_found then
                        l_status := 'Configuration not present for Device case Communication, under workflow ID table.'
                                    || ''
                                    || '. '
                                    || sqlerrm
                                    || chr(13)
                                    || chr(10)
                                    || dbms_utility.format_error_backtrace();

                        halo_db_logger.write_log('REST', 'HALO', '', 'GOM_COMM_DATA_INSERT_MIG', 4,
                                                 l_status);
                        return;
                end;

                l_content := (
                    case
                        when comm_rec.copyto is not null then
                            'CopyTo: '
                            || comm_rec.copyto
                            || ' '
                            || chr(10)
                            || '</br></br>'
                    end
                )
                             || (
                    case
                        when comm_rec.blindcopyto is not null then
                            'BlindCopyTo: '
                            || comm_rec.blindcopyto
                            || ' '
                            || chr(10)
                            || '</br></br>'
                    end
                )
                             || (
                    case
                        when comm_rec.mailsubject is not null then
                            'MailSubject: '
                            || comm_rec.mailsubject
                            || ' '
                            || chr(10)
                            || '</br></br>'
                    end
                )
                             || (
                    case
                        when comm_rec.mailbody is not null then
                            'MailBody: '
                            || comm_rec.mailbody
                            || ' '
                            || chr(10)
                            || '</br></br>'
                    end
                );

            end if;
        exception
            when others then
                l_status := 'master ID: '
                            || v_master_id
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', '', 'GOM_COMM_DATA_INSERT_MIG', 4,
                                         l_status);
                raise;
        end;

        begin                                                                                                                                                                                                                     --START gom_process_master new record
            gom_create_new_record(
                p_parent_id      => comm_rec.master_id,
                p_wf_coreprocess => 8,
                p_org_dest_id    => null,                                                                                                          --l_destination_master_id,
                p_orgentity_id   => null,
                p_territory_id   => null,
                p_product_id     => null,
                p_title          => nvl(
                    substr(comm_rec.mailsubject, 1, 255),
                    'No Title'
                ),
                p_master_url     => null,
                p_wf_id          => l_wf_id,
                p_description    => null,
                p_type           => 4, --v_psr_record_type, --Need to replace with actual PSR record type
                p_comments       => null,
                p_new_record     => v_master_id,
                p_schedule       => null,
                p_contents       => l_content,
                p_wf_task_id     => null
            );

            halo_db_logger.write_log('REST', 'HALO', '', 'GOM_COMM_DATA_INSERT_MIG', 4,
                                     'Creating record for parent case:' || comm_rec.master_id);

        exception
            when others then
                l_status := 'master ID: '
                            || v_master_id
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', 'MEDICINE', 'GOM_COMM_DATA_INSERT_MIG', 4,
                                         l_status);
                raise;
        end; --FINISH gom_process_master new record
        begin
            insert into gom_notifications (
                notif_id,
                master_id,
                master_revision,
                recipient,
                sent_timestamp
            ) values ( gom_notifications_seq.nextval,
                       v_master_id,
                       comm_rec.masterversion,
                       comm_rec.commcreated,
                       to_date(substr(comm_rec.senttimestamp, 1, 10),
                               'yyyy-mm-dd') );

        exception
            when others then
                l_status := 'Failed to attach communications to case: '
                            || l_id
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_COMM_DATA_INSERT_MIG', 4,
                                         l_status);
                raise;
        end;

        if comm_rec.casetype = 'Medicine' then
            begin --Start gom_attachment entry
                for attach_rec in (
                    select
                        *
                    from
                        json_table ( to_clob(comm_rec.attachment), '$[*]'
                            columns (
                                document_id varchar2 path '$.DOCUMENT_ID',
                                dos_extension varchar2 path '$.DOS_EXTENSION',
                                azure_file_name varchar2 path '$.AZURE_FILE_NAME',
                                azure_file_path varchar2 path '$.AZURE_FILE_PATH',
                                filename_in_application varchar2 path '$.FILENAME_IN_APPLICATION'
                            )
                        )
                ) loop
                    l_filename := attach_rec.document_id
                                  || '_'
                                  || attach_rec.azure_file_name;
                    gom_add_attachment(
                        p_master_id            => v_master_id,
                        p_revision             => comm_rec.masterversion,
                        p_object_store_ref_key => l_s3folder
                                                  || '/'
                                                  || get_unique_key(v_master_id, comm_rec.masterversion)
                                                  || '/'
                                                  || attach_rec.azure_file_name,
                        p_filename             => attach_rec.azure_file_name,
                        p_title                => attach_rec.filename_in_application,
                        p_description          => attach_rec.dos_extension,
                        p_author               => attach_rec.document_id,
                        p_comments             => attach_rec.azure_file_path,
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

                    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_COMM_DATA_INSERT_MIG', 4,
                                             l_status);
                    raise;
            end; --End GOM_ATTACHMENT entry
            begin
                select
                        json_object(
                            'documents' value json_arrayagg(
                                json_object(
                                    'halo_doc_id' value id,
                                    'documentum_doc_id' value author,
                                    'docname' value filename,
                                    'azurefilepath' value comments,
                                    'appfilename' value title
                                        --'aws_url' VALUE aws_url
                                returning clob)
                            returning clob)
                        returning clob)
                    as documents
                into v_doc_json
                from
                    (
                        select
                            id,
                            master_id,
                            revision,
                            filename,
                            author,
                            comments,
                            title
                                                        --, OBJECT_STORE_REF_KEY aws_url
                                                        --GOM_S3_PRESIGNED_URL (p_object => OBJECT_STORE_REF_KEY, p_strip_quotes => 1, p_type => 'POST') aws_url
                        from
                            gom_attachment
                        where
                                master_id = v_master_id
                            and revision = comm_rec.masterversion
                    )
                group by
                    master_id,
                    revision;

            exception
                when no_data_found then
                    v_doc_json := null;
            end;

            gom_adr_comm_import_log_proc(
                p_batch_id      => v_batch_id,
                p_adr_number    => comm_rec.adrnumber,
                p_adr_version   => comm_rec.masterversion,
                p_master_id     => v_master_id,
                p_revision      => comm_rec.masterversion,
                p_import_status =>
                                 case
                                     when l_status is null then
                                         'PASS'
                                     else
                                         'FAIL'
                                 end,
                p_error_message => l_status,
                p_version_json  => null,
                p_doc_json      => v_doc_json
            );
                        --V_MASTER_ID:=  GOM_PROCESS_MASTER_SEQ.NEXTVAL;
        else
            begin --Start gom_attachment entry
                for attach_rec in (
                    select
                        *
                    from
                        json_table ( to_clob(comm_rec.attachment), '$[*]'
                            columns (
                                id varchar2 path '$.id',
                                name varchar2 path '$.name',
                                title varchar2 path '$.title',
                                type varchar2 path '$.type',
                                comments varchar2 path '$.comments',
                                sourcefilepath varchar2 path '$.sourceFilePath'
                            )
                        )
                ) loop
                    l_filename := attach_rec.id
                                  || '_'
                                  || attach_rec.name;
                    gom_add_attachment(
                        p_master_id            => v_master_id,
                        p_revision             => 1,
                        p_object_store_ref_key => l_s3folder
                                                  || '/'
                                                  || get_unique_key(v_master_id, 1)
                                                  || '/'
                                                  || attach_rec.id
                                                  || '_'
                                                  || attach_rec.name,
                        p_filename             => attach_rec.id
                                      || '_'
                                      || attach_rec.name,
                        p_title                => attach_rec.name,
                        p_description          => attach_rec.id,
                        p_author               => '',
                        p_comments             => attach_rec.comments,
                        p_related_narrative    => attach_rec.sourcefilepath,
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

                    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_COMM_DATA_INSERT_MIG', 4,
                                             l_status);
                    raise;
            end; --End GOM_ATTACHMENT entry
            gom_device_comm_import_log_proc(
                p_batch_id      => 1,
                p_inc_number    => comm_rec.incidentnumber,
                p_comm_version  => comm_rec.masterversion,
                p_master_id     => v_master_id,
                p_revision      => comm_rec.masterversion,
                p_import_status =>
                                 case
                                     when l_status is null then
                                         'PASS'
                                     else
                                         'FAIL'
                                 end,
                p_error_message => l_status,
                p_version_json  => null,
                p_doc_json      => comm_rec.attachment
            );

            l_incidentnumber := comm_rec.incidentnumber;
            l_casetype := comm_rec.casetype;
        end if;

        if l_counter = 0 then
            l_master_string := to_char(v_master_id);
        else
            l_master_string := l_master_string
                               || ','
                               || v_master_id;
        end if;

        l_counter := l_counter + 1;
    end loop;
        --L_MASTER_STRING:=SUBSTR(L_MASTER_STRING, 1, LENGTH(L_MASTER_STRING) - 1);
    if l_casetype = 'Device' then
        v_doc_json := null;
        begin
            select
                json_arrayagg(
                    json_object(
                        'master_id' value master_id,
                                'attachments' value json_arrayagg(
                            json_object(
                                'halo_doc_id' value id,
                                'documentum_doc_id' value description,
                                'title' value title,
                                'sourceFilePath' value related_narrative
                                --'aws_url' VALUE aws_url
                            returning clob)
                        returning clob)
                    returning clob)
                returning clob)
            into p_batch_status
            from
                gom_attachment
            where
                master_id in ( (
                    select
                        dbms_lob.substr(regexp_substr(l_master_string, '[^,]+', 1, level))
                    from
                        dual
                    connect by
                        dbms_lob.compare(
                            regexp_substr(l_master_string, 1, level),
                            empty_clob()
                        ) != 0
                ) )
            group by
                master_id;

        exception
            when others then
                v_doc_json := null;
                l_status := 'master ID: '
                            || v_master_id
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_COMM_DATA_INSERT_MIG', 4,
                                         l_status);
                raise;
        end;
                --               select json_object( 'master_id' value V_MASTER_ID,
                --                      'doc_json' VALUE V_DOC_JSON
                --             RETURNING CLOB) J INTO P_BATCH_STATUS  FROM  DUAL;
        gom_e2br3_proc_icsr_json_import_log('INFO', 'GOM_COMM_DATA_INSERT_MIG', p_batch_status, 'HALORESPONSE');
    else
        begin
            select
                    json_object(
                        'batch_id' value batch_id,
                                'batch_details' value json_arrayagg(
                            json_object(
                                'adr_details' value j
                            returning clob)
                        returning clob)
                    returning clob)
                batch_status
            into p_batch_status
            from
                (
                    select
                            json_object(
                                'adr_number' value adr_number,
                                        'master_id' value master_id,
                                        'revision_details' value json_arrayagg(
                                    json_object(
                                        'revision' value revision,
                                        'import_status' value import_status,
                                        'error_message' value error_message,
                                        'doc_json' value doc_json
                                    returning clob)
                                returning clob)
                            returning clob)
                        j,
                            batch_id
                    from
                        gom_adr_comm_import_log
                    where
                        batch_id = v_batch_id
                    group by
                        adr_number,
                        master_id,
                        batch_id
                )
            group by
                batch_id;

        exception
            when others then
                v_doc_json := null;
                l_status := 'master ID: '
                            || v_master_id
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_COMM_DATA_INSERT_MIG', 4,
                                         l_status);
                gom_e2br3_proc_icsr_json_import_log('INFO', 'GOM_COMM_DATA_INSERT_MIG', p_batch_status, 'HALORESPONSE');
                raise;
        end;
    end if;

    commit;
    if p_batch_status is null
       or length(p_batch_status) = 0 then
        select
            json_object(
                'errorMessage' value 'There is no attachment present in this Communication'
            )
        into p_batch_status
        from
            dual;

    end if;

exception
    when others then
        rollback;
        v_errorstring := substr(sqlerrm, 1, 1000);
        l_status := 'master ID: '
                    || v_master_id
                    || '. '
                    || sqlerrm
                    || chr(13)
                    || chr(10)
                    || dbms_utility.format_error_backtrace();

        halo_db_logger.write_log('REST', 'HALO', null, 'GOM_COMM_DATA_INSERT_MIG', 4,
                                 l_status);
        gom_e2br3_proc_icsr_json_import_log('ERROR', 'GOM_COMM_DATA_INSERT_MIG', v_errorstring, 'NA');
        raise;
end gom_comm_data_insert_mig;
/


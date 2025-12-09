-- liquibase formatted sql
-- changeset HALO:1764246476038 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_device_psr_closure.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_device_psr_closure.sql:null:ae4358f15da7689547cd3acbb08a4c6be21d913d:create

create or replace procedure halo.gom_device_psr_closure (
    p_input_json     clob,
    p_master_id      out number,
    p_attachmenturls out clob,
    p_status         out varchar2
) as

    l_target_wf_task_id_psr number := gom_get_common_profile_value('Device intake PSR', 'Workflow Task ID');
    l_psr_count             number;
    l_process_id            number;
    v_master_id             number;
    l_attachmenturls        clob;
    l_status                varchar2(4000);
    l_id                    number;
    l_s3folder              varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER');
    l_record_prefix         varchar2(255) := gom_get_common_profile_value('Device intake module', 'Record prefix');
begin
    for psr_rec in (
        select
            *
        from
            json_table ( p_input_json, '$.report'
                columns (
                    reportdate date path '$.reportDate',
                    psrtype number path '$.psrType',
                    psrid varchar2 ( 50 ) path '$.psrId',
                    adverseeventdatefrom date path '$.adverseEventDateFrom', --NOT USED HERE
                    adverseeventdateto date path '$.adverseEventDateTo', --NOT USED HERE
                    reportercontactpersonfirstname varchar2 ( 100 ) path '$.reporterContactPersonFirstName',
                    reportercontactpersonsecondname varchar2 ( 100 ) path '$.reporterContactPersonSecondName',
                    reporterorgemailaddress varchar2 ( 100 ) path '$.reporterOrgEmailAddress',
                    nomenclaturecode varchar2 ( 10 ) path '$.nomenclatureCode',
                    modelnum varchar2 ( 255 ) path '$.modelNum',
                    mfrname varchar2 ( 100 ) path '$.mfrName',
                    status number path '$.status',
                    approvaldatefrom date path '$.approvalDateFrom',
                    approvaldateto date path '$.approvalDateTo'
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
                begin --START IF l_psr_count>0
                    select
                        master_id
                    into v_master_id
                    from
                        psr_approval
                    where
                        psr_identifier = psr_rec.psrid;

                    update psr_approval
                    set
                        approval_status = 4
                    where
                        master_id = v_master_id;

                    l_status := 'PSR ID: '
                                || psr_rec.psrid
                                || ' set to closed.';
                    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CLOSURE', 4,
                                             l_status);
                    p_status := l_status;
                end; --END IF l_psr_count>0
            else
                l_status := 'PSR ID: '
                            || psr_rec.psrid
                            || ' does not exist in system. Invalid PSR closure request.';
                halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CLOSURE', 4,
                                         l_status);
                p_status := l_status;
                return;
            end if;

        end;

        begin --CLOSE OPEN TASKS AND CREATE NEW CLOSURE TASK
            gom_complete_wf_step_new_task(
                p_wf_task_instance_id => gom_wf_current_task_inst_id(v_master_id),
                p_wf_next_task_id     => 3476,
                p_completed_time      => systimestamp,
                p_new_revision        => 0
            );

        end; --CLOSE OPEN TASKS AND CREATE NEW CLOSURE TASK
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
            gom_add_attachment(
                p_master_id            => v_master_id,
                p_revision             => 1,
                p_object_store_ref_key => l_s3folder
                                          || '/'
                                          || get_unique_key(v_master_id)
                                          || '/'
                                          || attach_rec.name,
                p_filename             => attach_rec.name,
                p_title                => attach_rec.title,
                p_description          => attach_rec.id,
                p_author               => '',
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

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CLOSURE', 4,
                                     l_status);
            p_status := l_status;
            return;
    end; --End GOM_ATTACHMENT entry  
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
                master_id = v_master_id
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

            halo_db_logger.write_log('REST', 'HALO', null, 'GOM_DEVICE_PSR_CLOSURE', 4,
                                     l_status);
            p_status := l_status;
            return;
    end;

exception
    when others then
        halo_db_logger.write_log('REST',
                                 'HALO',
                                 null,
                                 'GOM_DEVICE_PSR_CLOSURE',
                                 4,
                                 'Unhandled exception: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());

        p_status := l_status;
        return;
end gom_device_psr_closure;
/


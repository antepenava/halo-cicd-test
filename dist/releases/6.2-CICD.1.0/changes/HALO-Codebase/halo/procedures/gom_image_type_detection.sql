-- liquibase formatted sql
-- changeset HALO:1764324936684 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_image_type_detection.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_image_type_detection.sql:null:80d61cc3690d1552d768d96453e3513d6d0fc52a:create

create or replace procedure halo.gom_image_type_detection (
    p_instance_id number
) is 
------------------------------------------------ 
-- Purpose:            Determines the type of images attached to a record. Adds a keyword with the classification.
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update 
-- Changes:            1.0, 2021-02-21 Created (PSP) 
--                     
------------------------------------------------  

    l_master_id          number := gom_get_instance_master_id(p_instance_id);
    l_revision           number := gom_current_prec_revision(l_master_id);
    l_binarydoc          blob;
    l_json_doc           clob;
    l_type               varchar2(100);
    l_score              number;
    l_error              clob;
    l_count              number := 0;
    l_master_description varchar2(4000);
    cursor l_files is
    select
        key
    from
        (
            select
                xt."Key" key
            from
                gom_process_master,
                xmltable ( xmlnamespaces ( default 'http://s3.amazonaws.com/doc/2006-03-01/' ),
                'ListBucketResult/Contents'
                        passing ( sys.xmltype.createxml(gom_s3_listobjects(gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER'
                        )
                                                                           || '/'
                                                                           || get_unique_key(l_master_id, l_revision) || '/')) )
                    columns
                        "Key" varchar2(4000) path 'Key'
                ) xt
            where
                ( master_id = l_master_id )
                and nvl(master_deactivated, 0) = 0
                and ( instr(
                    upper(xt."Key"),
                    '.JPG'
                ) > 0
                      or instr(
                    upper(xt."Key"),
                    '.PNG'
                ) > 0
                      or instr(
                    upper(xt."Key"),
                    '.JPEG'
                ) > 0 ) -- Only include JPEG files are supported so far
                and current_revision = 1
        );

begin 
             
                -- Attachments

    for json_file in l_files loop
        l_json_doc := gom_image_type_ws(json_file.key);
        begin
            with message as (
                select
                    l_json_doc
                from
                    dual
            )
            select
                jt."message"
            into l_error
            from
                message so,
                json_table ( so.l_json_doc, '$'
                        columns (
                            "message" path '$."message"'
                        )
                    )
                as jt
            where
                jt."message" = 'Internal server error';

        exception
            when no_data_found then
                null; -- All good - no errors in convertion
        end;

        select
            jt.itype,
            jt.score
        into
            l_type,
            l_score
        from
            (
                json_table ( l_json_doc format json, '$.outputFile'
                    columns (
                        itype varchar2 ( 500 ) path '$.type',
                        score varchar2 ( 4000 ) path '$.score'
                    )
                )
            as jt );
     
     
                    -- Add keywords to the record
        insert into gom_process_master_x_keywords (
            master_id,
            keyword,
            context,
            confidence,
            create_time,
            modified_time
        ) values ( l_master_id,
                   substr(
                       get_filename(json_file.key),
                       1,
                       100
                   ),
                   l_type,
                   l_score,
                   current_timestamp,
                   current_timestamp );

        l_count := l_count + 1;
                    
                    -- Stop at 100 files
        if l_count > 100 then
            exit;
            update gom_wf_task_instance
            set
                wf_task_instance_notes = 'GOM_IMAGE_TYPE_DETECTION: Maximum 100 files can be processed in each batch'
            where
                wf_task_instance_id = p_instance_id;

        end if;

    end loop;

    if l_error is null then
        gom_complete_wf_step_bot(p_instance_id);
        update gom_wf_task_instance
        set
            wf_task_instance_notes = 'GOM_IMAGE_TYPE_DETECTION: Completed successfully, '
                                     || l_count
                                     || ' attachment(s) processed.'
        where
            wf_task_instance_id = p_instance_id;

    else
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_IMAGE_TYPE_DETECTION: ' || l_error
        where
            wf_task_instance_id = p_instance_id;

    end if;

exception
    when others then
        gom_write_log('ERROR: GOM_IMAGE_TYPE_DETECTION - Error processesing record '
                      || l_master_id
                      || ' ' || sqlerrm);
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_IMAGE_TYPE_DETECTION: ' || l_error
        where
            wf_task_instance_id = p_instance_id;

end;
/


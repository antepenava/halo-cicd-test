-- liquibase formatted sql
-- changeset HALO:1764324914223 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_basic_comprehend_to_json_r3_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_basic_comprehend_to_json_r3_bot.sql:null:b8fc2c2b7db1d8757bed1e58fce2ac3325ef2670:create

create or replace procedure halo.gom_basic_comprehend_to_json_r3_bot (
    p_instance_id number
) is  
------------------------------------------------  
-- Purpose:            Converts a basic JSON structure (HALO ICSR intake form, PAGE 151) into R3 JSON and creates and ICSR case based on the output. comprehend is used for the medical history of the input.  
--                     Populates the ICSR with keywords from JSON med terms and products 
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update  
-- Changes:            1.0, 2021-03-06 Created (PSP)  
--                     2.0, 2021-08-29 PSP, Updated due to JIRA HAL-37 
--                      
------------------------------------------------   

    l_master_id               number := gom_get_instance_master_id(p_instance_id);
    l_revision                number := gom_current_prec_revision(l_master_id);
    l_binarydoc               blob;
    l_json_doc                clob;
    l_comprehend              clob;
    l_r3_json                 clob;
    l_error                   clob;
    l_count                   number := 0;
    l_master_description      varchar2(4000);
    l_icsr_master_id          number;
    l_presigned_url_list      clob;
    l_presigned_filename_list clob;
    cursor l_files is
    select
        key,
        substr(key,
               instr(key, '/', 1, 4) + 1,
               length(key)) label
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
                and instr(
                    upper(xt."Key"),
                    '.JSON'
                ) > 0 -- Only include XML files  
                and current_revision = 1
        );

begin  
   
            ------------------------------------------ 
            -- Process attachments - if description field is blank 
            ------------------------------------------ 

    for json_file in l_files loop
        dbms_lob.createtemporary(l_binarydoc, false);
        begin
            l_binarydoc := gom_download_s3_object_blob(p_object => json_file.key);
        exception
            when others then
                l_error := 'Error downloading JSON comprehend file ' || json_file.key;
                halo_db_logger.write_log('Core', 'HALO', null, 'GOM_BASIC_COMPREHEND_TO_JSON_R3_BOT', 4,
                                         'ERROR: GOM_BASIC_COMPREHEND_TO_JSON_R3_BOT - '
                                         || l_error
                                         || ' - '
                                         || l_master_id
                                         || ' '
                                         || sqlerrm);

        end;

        if l_binarydoc is not null then
            begin  
                          -- Convert file to CLOB 
                select
                    to_clob(l_binarydoc)
                into l_json_doc
                from
                    dual; 
                          -- Convert Comprehend JSON to R3 JSON 
                if l_json_doc is not null then
                    gom_comprehend_basic_to_json_r3(
                        p_p151_json         => l_json_doc,
                        p_narrative         => null,
                        p_r3_json           => l_r3_json,
                        p_comprehend_source => l_comprehend
                    );

                end if;

                begin
                    with comprehend as (
                        select
                            l_r3_json
                        from
                            dual
                    )
                    select
                        jt.error
                    into l_error
                    from
                        comprehend so,
                        json_table ( so.l_r3_json, '$'
                                columns (
                                    error path '$."ERROR"'
                                )
                            )
                        as jt
                    where
                        jt.error is not null;

                exception
                    when no_data_found then
                        null; -- All good - no errors in convertion 
                end; 
                          -- Create ICSR report 
                if
                    l_json_doc is not null
                    and l_error is null
                then
                    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_BASIC_COMPREHEND_TO_JSON_R3_BOT', 2,
                                             'INFO: GOM_BASIC_COMPREHEND_TO_JSON_R3_BOT: Creating ICSR from JSON: ' || l_r3_json);

                    gom_e2br3_icsr_data_insert_call(
                        p_json_text               => l_r3_json,
                        p_new_master_id           => l_icsr_master_id,
                        p_presigned_url_list      => l_presigned_url_list,
                        p_presigned_filename_list => l_presigned_filename_list
                    );

                end if;

            exception
                when others then
                    l_error := 'Error reading or converting comprehend JSON';
                    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_BASIC_COMPREHEND_TO_JSON_R3_BOT', 4,
                                             'ERROR: GOM_BASIC_COMPREHEND_TO_JSON_R3_BOT - '
                                             || l_error
                                             || ' - '
                                             || l_master_id
                                             || ' '
                                             || sqlerrm);

            end;
        end if;     
                     
                    -- Add keywords to the record 
        insert into gom_process_master_x_keywords (
            master_id,
            keyword,
            context,
            confidence,
            create_time,
            modified_time
        ) 
                             
                            -- Add Keywords from Comprehend 
            select distinct
                l_icsr_master_id,
                jt.vtext,
                jt.category,
                max(jt.score),
                current_timestamp,
                current_timestamp
            from
                (
                    json_table ( l_json_doc format json, '$.Entities[*]'
                        columns (
                            vtext varchar2 ( 100 ) path '$.Text',
                            category varchar2 ( 100 ) path '$.Category',
                            score number path '$.Score'
                        )
                    )
                as jt )
            group by
                l_icsr_master_id,
                jt.vtext,
                jt.category; 
                     
                                 
                     -- Link icsr to the current record as a child and add json comprehend data to the narrative 
        update gom_process_master
        set
            master_parent_id = l_master_id
        where
                master_id = l_icsr_master_id
            and current_revision = 1;

        update gom_e2br3_h
        set
            h_1_comprehend = l_comprehend
        where
                master_id = l_icsr_master_id
            and revision = gom_current_prec_revision(l_icsr_master_id); 
                     
                    -- Copy attachments 
        gom_copy_s3_files_to_record(
            p_master_id        => l_master_id,
            p_target_master_id => l_icsr_master_id
        );
        l_count := l_count + 1; 
                     
                    -- Stop at 100 files 
        if l_count > 100 then
            exit;
            update gom_wf_task_instance
            set
                wf_task_instance_notes = 'GOM_BASIC_COMPREHEND_TO_JSON_R3_BOT: Maximum 100 comprehend files can be processed in each batch'
            where
                wf_task_instance_id = p_instance_id;

        end if;

    end loop;

    if
        l_error is null
        and l_count > 0
    then
        gom_complete_wf_step_bot(p_instance_id);
        update gom_wf_task_instance
        set
            wf_task_instance_notes = 'GOM_BASIC_COMPREHEND_TO_JSON_R3_BOT: Completed successfully, '
                                     || l_count
                                     || ' ICSR record(s) created.'
        where
            wf_task_instance_id = p_instance_id;

    elsif
        l_error is null
        and l_count = 0
    then
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_BASIC_COMPREHEND_TO_JSON_R3_BOT: No JSON file attached and no value in description field. '
        where
            wf_task_instance_id = p_instance_id;

    else
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_BASIC_COMPREHEND_TO_JSON_R3_BOT: ' || l_error
        where
            wf_task_instance_id = p_instance_id;

    end if;

exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_BASIC_COMPREHEND_TO_JSON_R3_BOT', 4,
                                 'ERROR: GOM_BASIC_COMPREHEND_TO_JSON_R3_BOT - Error processesing record '
                                 || l_master_id
                                 || ' '
                                 || sqlerrm);

        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_BASIC_COMPREHEND_TO_JSON_R3_BOT: ' || l_error
        where
            wf_task_instance_id = p_instance_id;

end;
/


-- liquibase formatted sql
-- changeset HALO:1764324916546 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_comprehend_to_json_r3_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_comprehend_to_json_r3_bot.sql:null:f217de5b9f2da94bc8eefccb92596bea636794cc:create

create or replace procedure halo.gom_comprehend_to_json_r3_bot (
    p_instance_id number
) is 
------------------------------------------------ 
-- Purpose:            Converts Comprehend data (JSON) into R3 JSON and creates and ICSR case based on the output. Input to comprehend is taken from the email body. If blank, it is taken from the attachment (related_narrative) field.
--                     Populates the ICSR with keywords from JSON med terms and products on top of the ICSR case form population.
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update 
-- Changes:            1.0, 2021-02-21 Created (PSP) 
--                     2.0, 2021-08-29 PSP, Updated due to JIRA HAL-37
--                     3.0, 2023-04-20 PSP, General updates to support POC / Demos 
--                     4.0, 2023-06-25 PSP, Updated to truncate keyword context to 100 
------------------------------------------------  

    l_master_id               number := gom_get_instance_master_id(p_instance_id);
    l_revision                number := gom_current_prec_revision(l_master_id);
    l_binarydoc               blob;
    l_json_doc                clob;
    l_r3_json                 clob;
    l_error                   clob;
    l_narrative               clob;
    l_narrativetranslated     clob;
    l_icsr_master_id          number;
    l_presigned_url_list      clob;
    l_presigned_filename_list clob;
    l_text                    clob;
    l_mailbody                clob;
    l_icsrpopulated           number := 0;
begin
    dbms_lob.createtemporary(l_narrative, false);
    dbms_lob.createtemporary(l_narrativetranslated, false);
    -- Get email body (And remove HTML formatting)
    begin
        select
            master_contents
        into l_mailbody
        from
            gom_process_master
        where
                current_revision = 1
            and master_id = l_master_id;

    exception
        when others then
            null;
    end;
        -- Get the mail body
    dbms_lob.append(l_narrative,
                    regexp_replace(l_mailbody, '<[^>]*>', ' '));
    halo_db_logger.write_log('Core',
                             'HALO',
                             null,
                             'GOM_COMPREHEND_TO_JSON_R3_BOT',
                             2,
                             'INFO: GOM_COMPREHEND_TO_JSON_R3_BOT: Appended mail to l_narrative. Size: '
                             || dbms_lob.getlength(l_narrative)
                             || ' chars');

    begin
        begin
            select
                related_narrative
            into l_text
            from
                (
                    select
                        related_narrative
                    from
                        gom_attachment
                    where
                            master_id = l_master_id
                        and revision = l_revision
                        and related_narrative is not null
                    order by
                        dbms_lob.getlength(related_narrative) desc
                )
            where
                rownum = 1;

        exception
            when no_data_found then
                l_text := empty_clob; -- no attachments - just ignore
        end;

        if dbms_lob.getlength(l_text) > 50 then
                -- Append the attachment narrative
            dbms_lob.append(l_narrative, l_text);
            halo_db_logger.write_log('Core',
                                     'HALO',
                                     null,
                                     'GOM_COMPREHEND_TO_JSON_R3_BOT',
                                     2,
                                     'INFO: GOM_COMPREHEND_TO_JSON_R3_BOT: Appended attachment to l_narrative. Size: '
                                     || dbms_lob.getlength(l_narrative)
                                     || ' chars');

        end if;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to concatenate the attachment with the mail body' || sqlerrm,
                p_pending_jobs => 0
            );

            return;
    end;
    
    -- Translate 
    begin
        l_narrativetranslated := gom_translate_ws(l_narrative);
    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to translate the narrative' || sqlerrm,
                p_pending_jobs => 0
            );

            return;
    end;

    if l_narrativetranslated is not null then
        ------------------------------------------
        -- Process text into structure ICSR data
        ------------------------------------------
        begin
            l_json_doc := gom_comprehend_ws(l_narrativetranslated);
            halo_db_logger.write_log('Core',
                                     'HALO',
                                     null,
                                     'GOM_COMPREHEND_TO_JSON_R3_BOT',
                                     2,
                                     'INFO: GOM_COMPREHEND_TO_JSON_R3_BOT: Retrieved comprehend json. Size: '
                                     || dbms_lob.getlength(l_json_doc)
                                     || ' chars');

        exception
            when others then
                l_error := 'Error calling comprend for the record description - ' || sqlerrm;
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Error calling comprend for the record description - ' || sqlerrm,
                    p_pending_jobs => 0
                );

                return;
        end;
        -- Convert Comprehend JSON to R3 JSON
        if l_json_doc is not null then
            select
                gom_comprehend_to_json_r3(l_json_doc, l_narrativetranslated, l_master_id)
            into l_r3_json
            from
                dual;

            halo_db_logger.write_log('Core',
                                     'HALO',
                                     null,
                                     'GOM_COMPREHEND_TO_JSON_R3_BOT',
                                     2,
                                     'INFO: GOM_COMPREHEND_TO_JSON_R3_BOT: Created R3 json. Size: '
                                     || dbms_lob.getlength(l_r3_json)
                                     || ' chars');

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
            select
                count(1)
            into l_icsrpopulated
            from
                gom_e2br3_c
            where
                master_id = l_master_id;

            if l_icsrpopulated = 0 then
                begin
                    gom_e2br3_icsr_data_insert(
                        p_json_text               => l_r3_json,
                        p_master_id               => l_master_id,
                        p_revision                => l_revision,
                        p_dml_type                => 'UPDATE',
                        p_new_master_id           => l_icsr_master_id,
                        p_presigned_url_list      => l_presigned_url_list,
                        p_presigned_filename_list => l_presigned_filename_list,
                        p_wf_task_id              => null
                    );

                    halo_db_logger.write_log('Core',
                                             'HALO',
                                             null,
                                             'GOM_COMPREHEND_TO_JSON_R3_BOT',
                                             2,
                                             'INFO: GOM_COMPREHEND_TO_JSON_R3_BOT: Created R3 from json. Size: '
                                             || dbms_lob.getlength(l_r3_json)
                                             || ' chars');

                exception
                    when others then
                        gom_update_task_notes(
                            p_instance_id  => p_instance_id,
                            p_flag         => 1,
                            p_notes        => 'ICSR case creation failed ('
                                       || sqlerrm
                                       || ')',
                            p_pending_jobs => 0
                        );

                        return;
                end;

            else
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => 1,
                    p_notes        => 'The ICSR form is already populated - AI intake does not support follow-up intake. Skipping ..'
                    ,
                    p_pending_jobs => 0
                );

                return;
            end if;

        else
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to convert AI data to the format required by HALO ('
                           || l_error
                           || ')',
                p_pending_jobs => 0
            );

            return;
        end if;
            
            -- Add keywords to the record
        insert into gom_process_master_x_keywords (
            master_id,
            keyword,
            context,
            score,
            create_time,
            modified_time
        )
            
            -- Add Keywords from Comprehend
            select distinct
                l_master_id,
                jt.vtext,
                substr(jt.category
                       ||
                    case
                        when jt.type is not null then
                            ' > ' || jt.type
                    end
                       ||
                    case
                        when jt.relationshiptype is not null then
                            ' > ' || jt.relationshiptype
                    end
                       ||
                    case
                        when jt.attrrelationshiptype is not null then
                            ' > ' || jt.attrrelationshiptype
                    end
                       ||
                    case
                        when jt.attrcategory is not null then
                            ' > ' || jt.attrcategory
                    end
                       ||
                    case
                        when jt.attrtext is not null then
                            ' > ' || jt.attrtext
                    end
                       ||
                    case
                        when jt.traitname is not null then
                            ' ('
                            || jt.traitname
                            || ')'
                    end, 1, 100),
                max(jt.score),
                current_timestamp,
                current_timestamp
            from
                (
                    json_table ( l_json_doc format json, '$.Entities[*]'
                        columns (
                            vtext varchar2 ( 100 ) path '$.Text',
                            category varchar2 ( 100 ) path '$.Category',
                            type path '$.Type',
                            relationshiptype path '$.RelationshipType',
                            score number path '$.Score',
                            nested path '$.Traits[0]'
                                columns (
                                    traitname path '$.Name'
                                ),
                            nested path '$.Attributes[0]'
                                columns (
                                    attrrelationshiptype path '$.RelationshipType',
                                    attrcategory path '$.Category',
                                    attrtext path '$."Text"'
                                )
                        )
                    )
                as jt )
            group by
                l_master_id,
                jt.vtext,
                jt.category,
                jt.type,
                jt.relationshiptype,
                jt.traitname,
                jt.attrrelationshiptype,
                jt.attrcategory,
                jt.attrtext;
                
            -- Populate the comprehend field
        update gom_e2br3_h
        set
            h_1_comprehend = l_json_doc
        where
                master_id = l_master_id
            and revision = gom_current_prec_revision(l_master_id);

        if l_error is null then
            gom_complete_wf_step_bot(p_instance_id);
            update gom_wf_task_instance
            set
                wf_task_instance_notes = 'ICSR forms populated'
            where
                wf_task_instance_id = p_instance_id;

        else
            update gom_wf_task_instance
            set
                wf_flag_task_step = 1,
                wf_task_instance_notes = 'Unexpected error during processing ('
                                         || l_error
                                         || ')'
            where
                wf_task_instance_id = p_instance_id;

        end if;

    else
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Nothing to process - continuing..',
            p_pending_jobs => 0
        );

        gom_complete_wf_step_bot(p_instance_id);
        return;
    end if;

exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_COMPREHEND_TO_JSON_R3_BOT', 4,
                                 'Error processesing record '
                                 || l_master_id
                                 || ' '
                                 || sqlerrm);

        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'GOM_COMPREHEND_TO_JSON_R3_BOT: ' || l_error
        where
            wf_task_instance_id = p_instance_id;

end;
/


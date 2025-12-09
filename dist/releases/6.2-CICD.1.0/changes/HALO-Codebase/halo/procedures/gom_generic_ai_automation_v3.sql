-- liquibase formatted sql
-- changeset HALO:1764324932807 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_generic_ai_automation_v3.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_generic_ai_automation_v3.sql:null:cc8c8bd5dd4de294dc1968fc0e7861c83197a97c:create

create or replace procedure halo.gom_generic_ai_automation_v3 (
    p_instance_id number
) is
    ------------------------------------------------ 
    -- Purpose:            This proc extract entity and update in GOM_MASTER_METADATA. 
    -- GOM_MASTER_METADATA table is used for case creation and Anotate document
    -- Version:            1.0, 2024-12-06 (ABNISH KUMAR) 
    ------------------------------------------------ 
    l_master_id          number := gom_get_instance_master_id(p_instance_id);
    l_revision           number := gom_current_prec_revision(l_master_id);
    l_mailbody           clob;
    l_mailsubject        varchar2(1000);
    l_narrative          clob;
    l_unstructured_count number;
    l_response           clob;
    type cur_typ is ref cursor;
    c                    cur_typ;
begin
    -- Initializing task notes
    halo_db_logger.write_log('Unstructured', 'HALO', 'GOM_GENERIC_AI_AUTOMATION_V3', 'GOM_GENERIC_AI_AUTOMATION_V3', 2,
                             'Started  for master id' || l_master_id);

    gom_update_task_notes(
        p_instance_id  => p_instance_id,
        p_flag         => null,
        p_notes        => 'Initiated processing..',
        p_pending_jobs => null
    );
    -- Fetch the mail body and subject
    begin
        select
            master_contents,
            master_title
        into
            l_mailbody,
            l_mailsubject
        from
            gom_process_master
        where
                current_revision = 1
            and master_id = l_master_id;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => null,
                p_notes        => 'No mail body to process..',
                p_pending_jobs => 0
            );

            dbms_output.put_line('Error  ' || sqlerrm);
    end;

    -- Create a temporary CLOB for the narrative
    dbms_lob.createtemporary(l_narrative, false);
    -- Append mail subject and body if available
    if l_mailsubject is not null then
        dbms_lob.append(l_narrative,
                        regexp_replace(l_mailsubject, '<[^>]*>', ' '));
    end if;

    if l_mailbody is not null then
        dbms_lob.append(l_narrative,
                        regexp_replace(l_mailbody, '<[^>]*>', ' '));
    end if;
    -- Check and process unstructured attachments
    select
        count(1)
    into l_unstructured_count
    from
        gom_attachment
    where
            master_id = l_master_id
        and revision = l_revision
        and ( reference_notes is null
              or reference_notes = 0 )
        and related_narrative is not null;

    halo_db_logger.write_log('Unstructured', 'HALO', 'GOM_GENERIC_AI_AUTOMATION_V3', 'GOM_GENERIC_AI_AUTOMATION_V3', 2,
                             'unstructured_count Count:  ' || l_unstructured_count);

    if l_unstructured_count > 0 then
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => null,
            p_notes        => 'Processing unstructured attachments',
            p_pending_jobs => null
        );

        for rec in (
            select
                related_narrative,
                title
            from
                gom_attachment
            where
                    master_id = l_master_id
                and revision = l_revision
                and lower(keywords) like '%unstructured%'
                and related_narrative is not null
            order by
                dbms_lob.getlength(related_narrative) desc
            fetch first 3 rows only
        ) loop
            dbms_lob.append(l_narrative,
                            chr(10));
            dbms_lob.append(l_narrative, ' -------- '
                                         || rec.title
                                         || ' --------- ');
            dbms_lob.append(l_narrative, rec.related_narrative);
        end loop;

    end if;
    -- Translate narrative if available
    if l_narrative is not null then
        begin
            l_narrative := replace(
                replace(
                    dbms_lob.substr(l_narrative, 32767, 1),
                    chr(10),
                    ''
                ),
                chr(13),
                ''
            );

            l_narrative := gom_translate_ws(l_narrative);
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => null,
                p_notes        => 'Narrative-size after translation: '
                           || dbms_lob.getlength(l_narrative) / 1000
                           || 'kb',
                p_pending_jobs => null
            );

        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_instance_id,
                    p_flag         => null,
                    p_notes        => 'Translation not available - keeping original narrative',
                    p_pending_jobs => null
                );
        end;
    end if;
    
    -- removing double quotes
    l_narrative := replace(l_narrative, '"', '');
    -- Get OpenAI response and process JSON
    begin
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => null,
            p_notes        => 'pass payload to nlp..',
            p_pending_jobs => 0
        );

        if l_revision is not null then
            -- insert for narrative
            insert into gom_master_metadata (
                master_id,
                master_revision,
                dataelement_name,
                dataelement_value,
                seq1,
                seq2,
                score,
                score_type,
                confidence_score,
                create_time
            ) values ( l_master_id,
                       l_revision,
                       'INCIDENT_SUMMARY_NARRATIVE',
                       l_narrative,
                       99999,
                       99999,
                       1,
                       3,
                       1,
                       systimestamp );

            l_response := get_openai_response(
                to_char(l_narrative),
                l_master_id
            );
            halo_db_logger.write_log('Unstructured',
                                     'HALO',
                                     'GOM_GENERIC_AI_AUTOMATION_V3',
                                     'GOM_GENERIC_AI_AUTOMATION_V3',
                                     2,
                                     'Response:  '
                                     || substr(l_response, 1, 1000));

        end if;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => null,
                p_notes        => 'No mail body to process..',
                p_pending_jobs => 0
            );

            halo_db_logger.write_log('Unstructured', 'HALO', 'GOM_GENERIC_AI_AUTOMATION_V3', 'GOM_GENERIC_AI_AUTOMATION_V3', 2,
                                     'Error  ' || sqlerrm);

            return;
    end;

    begin
        for c_rec in (
            select
                *
            from
                json_table ( l_response, '$.result[*]'
                    columns (
                        dataelement_name varchar2 ( 255 ) path '$.DATAELEMENT_NAME',
                        dataelement_value clob path '$.DATAELEMENT_VALUE',
                        score number path '$.SCORE',
                        score_type number path '$.SCORE_TYPE',
                        seq1 number path '$.SEQ1',
                        seq2 number path '$.SEQ2',
                        confidence_score number path '$.CONFIDENCE_SCORE'
                --master_id NUMBER PATH '$.MASTER_ID',
                --create_time TIMESTAMP PATH '$.CREATE_TIME',
                --dataelement_id NUMBER PATH '$.DATAELEMENT_ID',
                --verified_state NUMBER PATH '$.VERIFIED_STATE',
                --verified_by_user VARCHAR2(500) PATH '$.VERIFIED_BY_USER',
                --reason_description CLOB PATH '$.REASON_DESCRIPTION',
                --reason_id NUMBER PATH '$.REASON_ID',
                --master_revision NUMBER PATH '$.MASTER_REVISION',
                    )
                )
        ) loop
        -- Process and insert data into GOM_MASTER_METADATA table
            begin
          -- Clean up SEQ2 (replace '-' and trim spaces)
                c_rec.seq2 := trim(replace(c_rec.seq2, '-', ''));

                insert into gom_master_metadata (
                    master_id,
                    master_revision,
                    dataelement_name,
                    dataelement_value,
                    seq1,
                    seq2,
                    score,
                    score_type,
                    confidence_score,
                    create_time
                ) values ( l_master_id,
                           l_revision,
                           trim(c_rec.dataelement_name),
                           trim(c_rec.dataelement_value),
                           c_rec.seq1,
                           c_rec.seq2,
                           c_rec.score,
                           c_rec.score_type,
                           1,
                           systimestamp );
        -- halo_db_logger.write_log('Unstructured', 'HALO', 'GOM_GENERIC_AI_AUTOMATION_V3', 'GOM_GENERIC_AI_AUTOMATION_V3', 2,'Insert  '|| c_rec.dataelement_name || ' ' || c_rec.dataelement_value);
            exception
                when others then
                    halo_db_logger.write_log('Unstructured',
                                             'HALO',
                                             'GOM_GENERIC_AI_AUTOMATION_V3',
                                             'GOM_GENERIC_AI_AUTOMATION_V3',
                                             2,
                                             'INSERT Error  '
                                             || substr(sqlerrm, 1, 2000));

                    raise;
            end;
        end loop;
    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => null,
                p_notes        => 'No mail body to process..',
                p_pending_jobs => 0
            );

            halo_db_logger.write_log('Unstructured',
                                     'HALO',
                                     'GOM_GENERIC_AI_AUTOMATION_V3',
                                     'GOM_GENERIC_AI_AUTOMATION_V3',
                                     2,
                                     'Error  '
                                     || substr(sqlerrm, 1, 2000));

            return;
    end;

    halo_db_logger.write_log('Unstructured', 'HALO', 'GOM_GENERIC_AI_AUTOMATION_V3', 'GOM_GENERIC_AI_AUTOMATION_V3', 2,
                             'Response: Data Inserted Successfully in table GOM_MASTER_METADATA');
    -- Free the temporary LOB
    gom_update_task_notes(
        p_instance_id  => p_instance_id,
        p_flag         => null,
        p_notes        => 'Populated Metadata successfully, view score review.',
        p_pending_jobs => null
    );
     -- Bot has been completed after inserting data
    -- GOM_COMPLETE_WF_STEP_BOT(p_instance_id);
exception
    when others then
        halo_db_logger.write_log('Unstructured', 'HALO', null, 'GOM_GENERIC_AI_AUTOMATION_V3', 4,
                                 'Failed to process the response for master id '
                                 || l_master_id
                                 || '. '
                                 || sqlerrm
                                 || ' (at ) '
                                 || dbms_utility.format_error_backtrace);

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'The AI automation failed to process the case - please refer to the system error log for further details.'
            ,
            p_pending_jobs => null
        );

end;
/


-- liquibase formatted sql
-- changeset HALO:1764246560509 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\process_extract_keyword.sql
-- sqlcl_snapshot src/database/halo/procedures/process_extract_keyword.sql:null:19adc5e898fb9936ceed31ef8d9e12a3bf5bce3b:create

create or replace procedure halo.process_extract_keyword (
    p_instance_id in number
) is

    l_master_id number := gom_get_instance_master_id(p_instance_id);
    l_revision  number := gom_current_prec_revision(l_master_id);
    l_narrative clob;
    l_response  clob;
begin
    ------------------------------------------------ 
    -- Purpose:            This proc extract keyword and update in GOM_MASTER_METADATA and GOM_PROCESS_MASTER_X_KEYWORDS. 
    -- GOM_MASTER_METADATA table is used for Annotate document
    -- GOM_PROCESS_MASTER_X_KEYWORDS table is used for keyword display
    -- Version:            1.0, 2024-12-02 (ABNISH KUMAR) 
    ------------------------------------------------ 
    -- Initialize temporary LOB for l_narrative
    dbms_lob.createtemporary(l_narrative, false);
    -- Process the top 3 attachments based on text length
    for rec in (
        select
            related_narrative,
            title
        from
            (
                select
                    related_narrative,
                    title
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
            rownum < 4
    ) loop
        -- Append text to l_narrative after removing double quotes
        dbms_lob.append(l_narrative,
                        replace(rec.related_narrative, '"', ''));
    end loop;
    -- Output a portion of l_narrative for debugging
    dbms_output.put_line('Narrative: ' || substr(l_narrative, 1, 1000));
    halo_db_logger.write_log('Literature',
                             'HALO',
                             'PROCESS_EXTRACT_KEYWORD',
                             'PROCESS_EXTRACT_KEYWORD',
                             2,
                             'Narrative: '
                             || substr(l_narrative, 1, 1000));

    -- Simulate OpenAI response function
    -- Replace 'get_openai_response' with actual implementation
    l_response := get_openai_response(l_narrative, l_master_id);
    -- Output a portion of the response for debugging
    if l_response is not null then
        dbms_output.put_line('Response: ' || substr(l_response, 1, 1000));
        halo_db_logger.write_log('Literature',
                                 'HALO',
                                 'PROCESS_EXTRACT_KEYWORD',
                                 'PROCESS_EXTRACT_KEYWORD',
                                 2,
                                 'Response: '
                                 || substr(l_response, 1, 1000));

        -- Parse the JSON response and insert into tables
        for rec in (
            select
                jt.*
            from
                    json_table ( l_response, '$.result[*]'
                        columns (
                            dataelement_name varchar2 ( 100 ) path '$.DATAELEMENT_NAME',
                            dataelement_value clob path '$.DATAELEMENT_VALUE',
                            chunk varchar2 ( 100 ) path '$.CHUNK',
                            score_type number path '$.SCORE_TYPE',
                            score number path '$.SCORE',
                            seq1 varchar2 ( 20 ) path '$.SEQ1',
                            seq2 varchar2 ( 20 ) path '$.SEQ2'
                        )
                    )
                jt
        ) loop
            -- Clean up SEQ2 (replace '-' and trim spaces)
            rec.seq2 := trim(replace(rec.seq2, '-', ''));
            -- Log parsed values for debugging
            -- DBMS_OUTPUT.PUT_LINE('DATAELEMENT_NAME: ' || rec.DATAELEMENT_NAME);
            -- DBMS_OUTPUT.PUT_LINE('DATAELEMENT_VALUE: ' || rec.DATAELEMENT_VALUE);
            -- DBMS_OUTPUT.PUT_LINE('CHUNK: ' || rec.CHUNK);
            -- DBMS_OUTPUT.PUT_LINE('SCORE_TYPE: ' || rec.SCORE_TYPE);
            -- DBMS_OUTPUT.PUT_LINE('SCORE: ' || rec.SCORE);
            -- DBMS_OUTPUT.PUT_LINE('SEQ1: ' || rec.SEQ1);
            -- DBMS_OUTPUT.PUT_LINE('SEQ2: ' || rec.SEQ2);
            -- DBMS_OUTPUT.PUT_LINE('---------------------------');
            -- Insert into GOM_MASTER_METADATA
            insert into gom_master_metadata (
                master_id,
                master_revision,
                dataelement_name,
                dataelement_value,
                score,
                score_type,
                seq1,
                seq2,
                confidence_score
            ) values ( l_master_id,
                       l_revision,
                       rec.dataelement_name,
                       rec.dataelement_value,
                       rec.score,
                       rec.score_type,
                       rec.seq1,
                       rec.seq2,
                       1 );
            -- Update or Insert into GOM_PROCESS_MASTER_X_KEYWORDS
            merge into gom_process_master_x_keywords tgt
            using (
                select
                    l_master_id                           as master_id,
                    rec.dataelement_name                  as keyword,
                    substr(rec.dataelement_value, 1, 100) as context,
                    rec.score                             as confidence
                from
                    dual
            ) src on ( tgt.master_id = src.master_id
                       and tgt.keyword = src.keyword )
            when matched then update
            set tgt.context = src.context,
                tgt.confidence = src.confidence
            when not matched then
            insert (
                master_id,
                keyword,
                context,
                confidence )
            values
                ( src.master_id,
                  src.keyword,
                  src.context,
                  src.confidence );

        end loop;

    else
        --dbms_output.put_line('No response received.');
        halo_db_logger.write_log('Literature', 'HALO', 'PROCESS_EXTRACT_KEYWORD', 'PROCESS_EXTRACT_KEYWORD', 2,
                                 'No response received.');
    end if;  
    -- Free the temporary LOB
    dbms_lob.freetemporary(l_narrative);
    halo_db_logger.write_log('Literature', 'HALO', 'PROCESS_EXTRACT_KEYWORD', 'PROCESS_EXTRACT_KEYWORD', 2,
                             'Processing completed successfully.');
    --dbms_output.put_line('Processing completed successfully.');
exception
    when others then
        -- Free the temporary LOB in case of an error
        if dbms_lob.isopen(l_narrative) = 1 then
            dbms_lob.freetemporary(l_narrative);
        end if;
        -- Log the error message
        halo_db_logger.write_log('Literature', 'HALO', 'PROCESS_EXTRACT_KEYWORD', 'PROCESS_EXTRACT_KEYWORD', 2,
                                 'Error: ' || sqlerrm);
        --dbms_output.put_line('Error: ' || SQLERRM);
        raise;
end process_extract_keyword;
/


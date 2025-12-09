-- liquibase formatted sql
-- changeset HALO:1764246560605 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\process_gom_data.sql
-- sqlcl_snapshot src/database/halo/procedures/process_gom_data.sql:null:88891e9da5c62cc481d2ef5fda1e980bffda6c0e:create

create or replace procedure halo.process_gom_data (
    p_instance_id in number
) is
    l_master_id number := 34177810; -- Replace with actual value or parameter
    l_revision  number := 1; -- Replace with actual value or parameter
    l_narrative clob;
    l_response  clob;
begin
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
    -- Simulate OpenAI response function
    -- Replace 'get_openai_response' with actual implementation
    l_response := get_openai_response(l_narrative);
    -- Output a portion of the response for debugging
    if l_response is not null then
        dbms_output.put_line('Response: ' || substr(l_response, 1, 1000));
    else
        dbms_output.put_line('No response received.');
    end if;
    -- Parse the JSON response and insert into tables
    for rec in (
        select
            jt.*
        from
                json_table ( l_response, '$.result[*]'
                    columns (
                        dataelement_name varchar2 ( 100 ) path '$.DATAELEMENT_NAME',
                        dataelement_value varchar2 ( 100 ) path '$.DATAELEMENT_VALUE',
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
        dbms_output.put_line('DATAELEMENT_NAME: ' || rec.dataelement_name);
        dbms_output.put_line('DATAELEMENT_VALUE: ' || rec.dataelement_value);
        dbms_output.put_line('CHUNK: ' || rec.chunk);
        dbms_output.put_line('SCORE_TYPE: ' || rec.score_type);
        dbms_output.put_line('SCORE: ' || rec.score);
        dbms_output.put_line('SEQ1: ' || rec.seq1);
        dbms_output.put_line('SEQ2: ' || rec.seq2);
        dbms_output.put_line('---------------------------');
        -- Insert into GOM_MASTER_METADATA
        -- INSERT INTO GOM_MASTER_METADATA (
        --     master_id, master_revision, dataelement_name, 
        --     dataelement_value, score, score_type, seq1, seq2
        -- ) VALUES (
        --     l_master_id, l_revision, rec.DATAELEMENT_NAME, 
        --     rec.DATAELEMENT_VALUE, rec.SCORE, rec.SCORE_TYPE, 
        --     rec.SEQ1, rec.SEQ2
        -- );
        -- Update or Insert into GOM_PROCESS_MASTER_X_KEYWORDS
        merge into gom_process_master_x_keywords tgt
        using (
            select
                l_master_id           as master_id,
                rec.dataelement_name  as keyword,
                rec.dataelement_value as context,
                rec.score             as confidence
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
    -- Free the temporary LOB
    dbms_lob.freetemporary(l_narrative);
    dbms_output.put_line('Processing completed successfully.');
exception
    when others then
        -- Free the temporary LOB in case of an error
        if dbms_lob.isopen(l_narrative) = 1 then
            dbms_lob.freetemporary(l_narrative);
        end if;
        -- Log the error message
        dbms_output.put_line('Error: ' || sqlerrm);
        raise;
end process_gom_data;
/


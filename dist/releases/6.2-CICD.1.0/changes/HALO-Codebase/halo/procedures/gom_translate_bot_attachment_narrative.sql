-- liquibase formatted sql
-- changeset HALO:1764324978282 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_translate_bot_attachment_narrative.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_translate_bot_attachment_narrative.sql:null:de87e60945e94c882c0830885f17802722c11f46:create

create or replace procedure halo.gom_translate_bot_attachment_narrative (
    p_wf_task_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            This procedure handles the automation of workflow task steps configured to perform translation via an AWS webservice. 
--                     The procedure is hardcoded to run on the attachment narrative field. Translation is attached as a PDF.
--                     The automation requires that the attachment narrative is formatted as json, with text split in pages.  
--                     
-- Input/Output:       p_wf_task_instance_id: ID of the task instance configured for translation 
-- Version:            1.0, 2023-01-28 
-- Changes:            1.0, Created (PSP) https://insife.atlassian.net/browse/HLP-3409
------------------------------------------------  
    l_master_id    number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision     number := gom_current_prec_revision(l_master_id);
    l_narrative    clob;
    l_result       varchar2(20000 char);
    l_finaldoc     clob := empty_clob();
    l_err          varchar2(4000 char);
    l_url          varchar2(4000 char);
    l_filename     varchar2(1000);
    l_doc          blob;
    l_blob_id      number;
    l_pagebreak    varchar2(100) := '<p style="page-break-after: always;">';
    l_pagebreakend varchar2(10) := '</p>';
    l_inscope      number;
begin
    select
        count(1)
    into l_inscope
    from
        gom_process_master_x_keywords
    where
            context = 'TAG'
        and keyword = 'Translate'
        and master_id = l_master_id;

    if l_inscope = 0 then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => null,
            p_notes        => 'Record not tagged for translation .. skipping',
            p_pending_jobs => 0
        );

    else
        dbms_lob.createtemporary(l_finaldoc, false);
        -- Get narrative
        begin
            select
                related_narrative,
                'Translated ' || filename
            into
                l_narrative,
                l_filename
            from
                gom_attachment
            where
                    master_id = l_master_id
                and revision = l_revision
                and related_narrative is json;

        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => null,
                    p_notes        => 'No attahcment narrative to translate. Skipping..',
                    p_pending_jobs => 0
                );

                gom_complete_wf_step_bot(p_wf_task_instance_id);
        end;
    
        -- Translate 
        begin
            
            -- Hardcoded "hack" as each page is provided with a destinct json element name - max 550 pages.
            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page1'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 1</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page2'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 2</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page3'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 3</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page4'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 4</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page5'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 5</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page6'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 6</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page7'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 7</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page8'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 8</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page9'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 9</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page10'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 10</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page11'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 11</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page12'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 12</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page13'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 13</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page14'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 14</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page15'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 15</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page16'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 16</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page17'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 17</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page18'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 18</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page19'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 19</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page20'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 20</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page21'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 21</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page22'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 22</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page23'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 23</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page24'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 24</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page25'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 25</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page26'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 26</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page27'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 27</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page28'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 28</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page29'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 29</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page30'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 30</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page31'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 31</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page32'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 32</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page33'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 33</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page34'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 34</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page35'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 35</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page36'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 36</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page37'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 37</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page38'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 38</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page39'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 39</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page40'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 40</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page41'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 41</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page42'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 42</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page43'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 43</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page44'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 44</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page45'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 45</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page46'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 46</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page47'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 47</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page48'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 48</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page49'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 49</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page50'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 50</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page51'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 51</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page52'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 52</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page53'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 53</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page54'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 54</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page55'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 55</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page56'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 56</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page57'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 57</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page58'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 58</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page59'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 59</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page60'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 60</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page61'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 61</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page62'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 62</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page63'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 63</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page64'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 64</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page65'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 65</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page66'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 66</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page67'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 67</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page68'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 68</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page69'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 69</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page70'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 70</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page71'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 71</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page72'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 72</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page73'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 73</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page74'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 74</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page75'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 75</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page76'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 76</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page77'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 77</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page78'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 78</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page79'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 79</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page80'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 80</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page81'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 81</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page82'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 82</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page83'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 83</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page84'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 84</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page85'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 85</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page86'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 86</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page87'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 87</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page88'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 88</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page89'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 89</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page90'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 90</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page91'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 91</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page92'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 92</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page93'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 93</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page94'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 94</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page95'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 95</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page96'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 96</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page97'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 97</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page98'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 98</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page99'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 99</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page100'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 100</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page101'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 101</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page102'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 102</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page103'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 103</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page104'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 104</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page105'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 105</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page106'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 106</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page107'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 107</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page108'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 108</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page109'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 109</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page110'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 110</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page111'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 111</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page112'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 112</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page113'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 113</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page114'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 114</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page115'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 115</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page116'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 116</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page117'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 117</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page118'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 118</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page119'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 119</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page120'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 120</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page121'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 121</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page122'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 122</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page123'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 123</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page124'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 124</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page125'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 125</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page126'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 126</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page127'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 127</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page128'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 128</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page129'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 129</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page130'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 130</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page131'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 131</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page132'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 132</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page133'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 133</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page134'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 134</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page135'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 135</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page136'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 136</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page137'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 137</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page138'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 138</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page139'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 139</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page140'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 140</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page141'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 141</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page142'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 142</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page143'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 143</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page144'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 144</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page145'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 145</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page146'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 146</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page147'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 147</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page148'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 148</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page149'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 149</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page150'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 150</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page151'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 151</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page152'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 152</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page153'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 153</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page154'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 154</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page155'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 155</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page156'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 156</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page157'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 157</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page158'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 158</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page159'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 159</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page160'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 160</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page161'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 161</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page162'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 162</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page163'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 163</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page164'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 164</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page165'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 165</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page166'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 166</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page167'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 167</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page168'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 168</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page169'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 169</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page170'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 170</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page171'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 171</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page172'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 172</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page173'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 173</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page174'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 174</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page175'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 175</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page176'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 176</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page177'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 177</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page178'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 178</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page179'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 179</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page180'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 180</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page181'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 181</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page182'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 182</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page183'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 183</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page184'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 184</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page185'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 185</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page186'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 186</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page187'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 187</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page188'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 188</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page189'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 189</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page190'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 190</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page191'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 191</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page192'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 192</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page193'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 193</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page194'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 194</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page195'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 195</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page196'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 196</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page197'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 197</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page198'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 198</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page199'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 199</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page200'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 200</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page201'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 201</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page202'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 202</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page203'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 203</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page204'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 204</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page205'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 205</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page206'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 206</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page207'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 207</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page208'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 208</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page209'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 209</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page210'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 210</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page211'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 211</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page212'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 212</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page213'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 213</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page214'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 214</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page215'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 215</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page216'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 216</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page217'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 217</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page218'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 218</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page219'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 219</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page220'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 220</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page221'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 221</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page222'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 222</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page223'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 223</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page224'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 224</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page225'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 225</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page226'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 226</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page227'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 227</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page228'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 228</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page229'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 229</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page230'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 230</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page231'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 231</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page232'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 232</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page233'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 233</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page234'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 234</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page235'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 235</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page236'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 236</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page237'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 237</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page238'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 238</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page239'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 239</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page240'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 240</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page241'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 241</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page242'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 242</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page243'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 243</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page244'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 244</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page245'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 245</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page246'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 246</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page247'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 247</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page248'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 248</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page249'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 249</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page250'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 250</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page251'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 251</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page252'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 252</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page253'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 253</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page254'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 254</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page255'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 255</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page256'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 256</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page257'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 257</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page258'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 258</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page259'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 259</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page260'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 260</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page261'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 261</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page262'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 262</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page263'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 263</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page264'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 264</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page265'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 265</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page266'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 266</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page267'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 267</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page268'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 268</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page269'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 269</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page270'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 270</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page271'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 271</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page272'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 272</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page273'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 273</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page274'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 274</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page275'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 275</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page276'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 276</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page277'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 277</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page278'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 278</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page279'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 279</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page280'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 280</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page281'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 281</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page282'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 282</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page283'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 283</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page284'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 284</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page285'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 285</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page286'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 286</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page287'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 287</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page288'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 288</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page289'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 289</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page290'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 290</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page291'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 291</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page292'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 292</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page293'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 293</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page294'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 294</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page295'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 295</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page296'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 296</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page297'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 297</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page298'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 298</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page299'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 299</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page300'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 300</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page301'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 301</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page302'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 302</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page303'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 303</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page304'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 304</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page305'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 305</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page306'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 306</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page307'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 307</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page308'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 308</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page309'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 309</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page310'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 310</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page311'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 311</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page312'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 312</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page313'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 313</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page314'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 314</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page315'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 315</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page316'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 316</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page317'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 317</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page318'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 318</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page319'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 319</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page320'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 320</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page321'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 321</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page322'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 322</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page323'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 323</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page324'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 324</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page325'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 325</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page326'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 326</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page327'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 327</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page328'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 328</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page329'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 329</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page330'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 330</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page331'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 331</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page332'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 332</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page333'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 333</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page334'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 334</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page335'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 335</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page336'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 336</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page337'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 337</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page338'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 338</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page339'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 339</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page340'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 340</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page341'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 341</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page342'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 342</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page343'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 343</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page344'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 344</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page345'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 345</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page346'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 346</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page347'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 347</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page348'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 348</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page349'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 349</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page350'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 350</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page351'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 351</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page352'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 352</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page353'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 353</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page354'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 354</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page355'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 355</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page356'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 356</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page357'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 357</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page358'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 358</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page359'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 359</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page360'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 360</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page361'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 361</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page362'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 362</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page363'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 363</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page364'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 364</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page365'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 365</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page366'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 366</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page367'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 367</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page368'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 368</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page369'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 369</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page370'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 370</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page371'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 371</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page372'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 372</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page373'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 373</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page374'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 374</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page375'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 375</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page376'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 376</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page377'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 377</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page378'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 378</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page379'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 379</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page380'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 380</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page381'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 381</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page382'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 382</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page383'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 383</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page384'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 384</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page385'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 385</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page386'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 386</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page387'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 387</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page388'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 388</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page389'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 389</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page390'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 390</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page391'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 391</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page392'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 392</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page393'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 393</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page394'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 394</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page395'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 395</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page396'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 396</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page397'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 397</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page398'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 398</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page399'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 399</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page400'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 400</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page401'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 401</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page402'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 402</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page403'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 403</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page404'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 404</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page405'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 405</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page406'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 406</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page407'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 407</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page408'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 408</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page409'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 409</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page410'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 410</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page411'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 411</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page412'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 412</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page413'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 413</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page414'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 414</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page415'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 415</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page416'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 416</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page417'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 417</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page418'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 418</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page419'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 419</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page420'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 420</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page421'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 421</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page422'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 422</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page423'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 423</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page424'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 424</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page425'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 425</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page426'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 426</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page427'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 427</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page428'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 428</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page429'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 429</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page430'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 430</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page431'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 431</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page432'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 432</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page433'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 433</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page434'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 434</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page435'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 435</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page436'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 436</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page437'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 437</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page438'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 438</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page439'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 439</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page440'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 440</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page441'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 441</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page442'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 442</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page443'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 443</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page444'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 444</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page445'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 445</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page446'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 446</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page447'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 447</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page448'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 448</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page449'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 449</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page450'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 450</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page451'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 451</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page452'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 452</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page453'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 453</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page454'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 454</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page455'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 455</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page456'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 456</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page457'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 457</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page458'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 458</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page459'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 459</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page460'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 460</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page461'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 461</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page462'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 462</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page463'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 463</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page464'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 464</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page465'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 465</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page466'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 466</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page467'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 467</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page468'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 468</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page469'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 469</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page470'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 470</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page471'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 471</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page472'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 472</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page473'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 473</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page474'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 474</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page475'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 475</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page476'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 476</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page477'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 477</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page478'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 478</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page479'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 479</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page480'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 480</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page481'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 481</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page482'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 482</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page483'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 483</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page484'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 484</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page485'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 485</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page486'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 486</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page487'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 487</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page488'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 488</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page489'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 489</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page490'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 490</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page491'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 491</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page492'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 492</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page493'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 493</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page494'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 494</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page495'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 495</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page496'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 496</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page497'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 497</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page498'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 498</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page499'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 499</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page500'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 500</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page501'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 501</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page502'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 502</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page503'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 503</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page504'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 504</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page505'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 505</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page506'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 506</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page507'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 507</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page508'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 508</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page509'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 509</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page510'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 510</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page511'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 511</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page512'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 512</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page513'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 513</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page514'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 514</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page515'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 515</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page516'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 516</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page517'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 517</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page518'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 518</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page519'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 519</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page520'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 520</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page521'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 521</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page522'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 522</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page523'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 523</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page524'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 524</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page525'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 525</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page526'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 526</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page527'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 527</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page528'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 528</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page529'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 529</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page530'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 530</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page531'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 531</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page532'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 532</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page533'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 533</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page534'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 534</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page535'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 535</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page536'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 536</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page537'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 537</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page538'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 538</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page539'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 539</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page540'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 540</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page541'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 541</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page542'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 542</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page543'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 543</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page544'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 544</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page545'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 545</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page546'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 546</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page547'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 547</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page548'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 548</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page549'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 549</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

            select
                gom_translate_ws(dat.page)
            into l_result
            from
                    json_table ( l_narrative, '$'
                        columns (
                            page varchar2 path '$.page550'
                        )
                    )
                dat;

            if l_result != 'REST call failed with code 502' then
                dbms_lob.append(l_finaldoc, l_pagebreak);
                dbms_lob.append(l_finaldoc, '<h1>Page 550</h1>');
                dbms_lob.append(l_finaldoc, l_result);
                dbms_lob.append(l_finaldoc, l_pagebreakend);
            else
                goto buildhtml;
            end if;

        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Translation failed (error in call to translation service)',
                    p_pending_jobs => 0
                );

                return;
        end;

        << buildhtml >>
        -- Create PDF

         begin
            gom_html_to_pdf(
                p_html     => l_finaldoc,
                p_filename => l_filename,
                p_response => l_url,
                p_error    => l_err
            );
        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Failed to convert narrative to PDF ('
                               || sqlerrm
                               || ')',
                    p_pending_jobs => 0
                );

                return;
        end;
        
        -- Get PDF 
        begin
            l_doc := gom_download_url_object_blob(p_object_url => l_url);
        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Failed to download translated document ('
                               || sqlerrm
                               || ')',
                    p_pending_jobs => 0
                );

                return;
        end;
        -- Attach PDF 
        begin
            gom_add_attachment(
                p_master_id   => l_master_id,
                p_revision    => l_revision,
                p_filename    => l_filename,
                p_title       => l_filename,
                p_description => 'Translated by HALO',
                p_blob        => l_doc,
                p_id          => l_blob_id
            );
        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => p_wf_task_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Failed to upload translated document',
                    p_pending_jobs => 0
                );

                return;
        end;
        -- Finalize..
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => null,
            p_notes        => 'Translation complete (see Attachments)',
            p_pending_jobs => 0
        );

    end if;

    gom_complete_wf_step_bot(p_wf_task_instance_id);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Translation failed ('
                       || sqlerrm
                       || ')',
            p_pending_jobs => 0
        );
end;
/


-- liquibase formatted sql
-- changeset HALO:1764324119597 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_generate_kpi_heatmap_tasks.sql
-- sqlcl_snapshot src/database/halo/functions/gom_generate_kpi_heatmap_tasks.sql:null:e4675fc6d4c6b29bb18b752cbda7e59bdcfe45f7:create

create or replace function halo.gom_generate_kpi_heatmap_tasks return clob is 
------------------------------------------------ 
-- Purpose:            Returns the HTML for the KPI Country Process Heatmap 
-- Input/Output:        
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    html_string    clob;
    record_count   number;
    v_ok_pct       number;
    v_css          varchar2(500);
    header_row     number;
    url            varchar2(1000);
    v_allinstances number;
    v_notok        number;
    v_wf_id        number;
    cursor processes is
    select distinct
        process,
        process_id,
        wf_id,
        task,
        task_id,
        kpi_high,
        kpi_low
    from
        gom_kpi_data_tasks
    order by
        process asc;

    cursor territories is
    select distinct
        territory,
        territory_id
    from
        gom_kpi_data
    order by
        territory asc;

begin
    header_row := 1;
    html_string := ''; 
     -- Generate header 
    html_string := html_string || '<tr>';
    for process_rec in processes loop
        if header_row = 1 then
            html_string := html_string || '<th class="a-IRR-header">Workflow (KPI low / High)</td>';
        end if;
        for terr_rec in territories loop
            if header_row = 1 then
                html_string := html_string
                               || '<th class="a-IRR-header">'
                               || terr_rec.territory
                               || '</td>';
            end if;
        end loop;

        header_row := 0;
    end loop;

    html_string := html_string || '</tr>'; 
     -- Content 
    for process_rec in processes loop
        html_string := html_string
                       || to_clob('<td nowrap>'
                                  || process_rec.process
                                  || ' > '
                                  || process_rec.task
                                  || ' ('
                                  || process_rec.kpi_low
                                  || '-'
                                  || process_rec.kpi_high || ')</td>');

        for terr_rec in territories loop
            begin
                v_allinstances := 0;
                v_ok_pct := 0;
                v_css := '';
                select
                    ok_pct,
                    css,
                    allinstances
                into
                    v_ok_pct,
                    v_css,
                    v_allinstances
                from
                    gom_kpi_data_tasks
                where
                        process = process_rec.process
                    and territory = terr_rec.territory
                    and task_id = process_rec.task_id
                    and gom_process_territory_access(process_id,
                                                     territory_id,
                                                     upper(v('APP_USER'))) > 0; -- User has access to process / territory - otherwise show no data 
            exception
                when no_data_found then
                    v_css := '';
            end;

            if v_css = ''
            or v_css is null then
                v_css := 'data-style="background-color:#AAFFAA;color:black;text-align:center;"';
            end if;
            url := apex_util.prepare_url(
                p_url           => 'f?p='
                         || v('APP_ID')
                         || ':60:'
                         || v('SESSION')
                         || '::NO:RP,60:P60_PROCESS_ID,P60_TERRITORY,P60_WORKFLOW,P60_TASK:'
                         || process_rec.process_id
                         || ','
                         || terr_rec.territory_id
                         || ','
                         || process_rec.wf_id
                         || ','
                         || process_rec.task_id,
                p_checksum_type => 'SESSION'
            );

            html_string := html_string
                           || to_clob('<td style="text-align:center"><span '
                                      || v_css
                                      || '><a href="'
                                      || url
                                      || '" style="color:white">'
                                      || v_ok_pct || '</a></span></td>');

        end loop;

        html_string := html_string || '</tr>';
    end loop;

    html_string := '<table width="100%">'
                   || html_string
                   || '</table><p></p>';
    html_string := html_string || '<table><tr><td width="20%"><span data-style="background-color:green;color:white;text-align:center;">KPI ok</span></td> 
     <td width="20%"><span data-style="background-color:#AAFFAA;color:black;text-align:center;">No data (or no access)</span></td> 
     <td width="20%"><span data-style="background-color:orange;color:white;text-align:center;">Below KPI high</span></td> 
     <td width="20%"><span data-style="background-color:darkred;color:white;text-align:center;">Below KPI low</span></td></tr></table>'
    ;
    return html_string;
end;
/


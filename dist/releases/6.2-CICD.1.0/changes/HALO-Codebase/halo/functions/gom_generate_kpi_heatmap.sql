-- liquibase formatted sql
-- changeset HALO:1764324119477 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_generate_kpi_heatmap.sql
-- sqlcl_snapshot src/database/halo/functions/gom_generate_kpi_heatmap.sql:null:6c6239e8ef4507801da2094adeb170fea820d898:create

create or replace function halo.gom_generate_kpi_heatmap return clob is 
------------------------------------------------ 
-- Purpose:            Returns the HTML for the KPI Country Process Heatmap 
-- Input/Output:        
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    html_string    clob;
    record_count   number;
    v_kpi_high     number;
    v_kpi_low      number;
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
        wf_id
    from
        gom_kpi_data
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
            html_string := html_string || '<th class="a-IRR-header">Workflow (KPI low / High)</th>';
        end if;
        for terr_rec in territories loop
            if header_row = 1 then
                html_string := html_string
                               || '<th class="a-IRR-header">'
                               || terr_rec.territory
                               || '</th>';
            end if;
        end loop;

        header_row := 0;
    end loop;

    html_string := html_string || '</tr>'; 
     -- Content 
    for process_rec in processes loop
        select
            wf_kpi_high,
            wf_kpi_low
        into
            v_kpi_high,
            v_kpi_low
        from
            gom_wf
        where
            wf_id = process_rec.wf_id;

        html_string := html_string
                       || to_clob('<td nowrap>'
                                  || process_rec.process
                                  || ' ('
                                  || v_kpi_low
                                  || '-'
                                  || v_kpi_high || ')</td>');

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
                    gom_kpi_data
                where
                        process = process_rec.process
                    and territory = terr_rec.territory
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
                         || '::NO:RP,60:P60_PROCESS_ID,P60_TERRITORY,P60_WORKFLOW:'
                         || process_rec.process_id
                         || ','
                         || terr_rec.territory_id
                         || ','
                         || process_rec.wf_id,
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


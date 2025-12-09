-- liquibase formatted sql
-- changeset HALO:1764324119712 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_generate_kpi_heatmap_tasks_org.sql
-- sqlcl_snapshot src/database/halo/functions/gom_generate_kpi_heatmap_tasks_org.sql:null:86bad587171e8a1f44ef83543ff008aae47d6137:create

create or replace function halo.gom_generate_kpi_heatmap_tasks_org return clob is 
------------------------------------------------ 
-- Purpose:            Returns the HTML for the KPI ORGANIZATION Process Heatmap 
-- Input/Output:        
-- Version:            2.0 
-- Changes:            1.0, 2018-02-03 Created (PSP) 
--                     2.0, 2019-06-22 (PSP) Added filter on Organizational entity admin (if this role is assigned access to all org. entities is granted) 
--                     3.0, 2019-11-14 (PSP) Updated to group on orgentity_id instead of name to support multiple organizations with same name  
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

    cursor orgentities is
    select distinct
        orgentity,
        orgentity_id
    from
        gom_kpi_data_org
    where
        gom_check_access_on_attributes(p_orgentity_id => orgentity_id) = 1
    order by
        orgentity asc;

begin
    header_row := 1;
    html_string := ''; 
 
     -- Generate header 
    html_string := html_string || '<tr>';
    for process_rec in processes loop
        if header_row = 1 then
            html_string := html_string || '<th class="a-IRR-header">Workflow (KPI low / High)</td>';
        end if;
        for org_rec in orgentities loop
            if header_row = 1 then
                html_string := html_string
                               || '<th class="a-IRR-header" width=100>'
                               || org_rec.orgentity
                               || '</th>';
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

        for org_rec in orgentities loop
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
                    gom_kpi_data_tasks_org
                where
                        process = process_rec.process
                    and orgentity_id = org_rec.orgentity_id
                    and task_id = process_rec.task_id 
              --  and GOM_CHECK_ACCESS_ON_ATTRIBUTES(org_rec.orgentity_id, null, null, null, null) > 0 
                    ; -- User has access to process / ORGENTITY - otherwise show no data 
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
                         || '::NO:RP,60:P60_PROCESS_ID,P60_ORGENTITY,P60_WORKFLOW,P60_TASK:'
                         || process_rec.process_id
                         || ','
                         || org_rec.orgentity_id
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


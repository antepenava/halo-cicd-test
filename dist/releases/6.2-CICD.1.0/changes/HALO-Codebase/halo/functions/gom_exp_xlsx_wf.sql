-- liquibase formatted sql
-- changeset HALO:1764243460208 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_exp_xlsx_wf.sql
-- sqlcl_snapshot src/database/halo/functions/gom_exp_xlsx_wf.sql:null:a5e73631339365c470c5f9545cfd04de5af78396:create

create or replace function halo.gom_exp_xlsx_wf (
    p_wf_list in varchar2
) return blob is 
--------------------------------------------------------------------------
-- Purpose:           This function exports (xlsx blob file) configuration items related to a list of workflow ids.  
-- Input/Output:      p_wf_list: List of Workflow IDs (separated by :)
-- Changes:           1.0, 2023-01-02, JD: Created 
--                    2.0, 2025-01-29, JD: HLP-7822/10773 additional wf configurations ("SHOW COMPLETED (DEFAULT)", "SHOW LAST (DEFAULT)", "SHOW OPEN (DEFAULT)")
--------------------------------------------------------------------------
    l_blob      blob;
    l_sql       varchar2(32767);
    l_sheet     pls_integer;
    l_toc_sheet pls_integer;
begin
	/*clear workbook*/
    xlsx_builder_pkg.clear_workbook;
	/*Table of content worksheet*/
    l_sheet := xlsx_builder_pkg.new_sheet('TOC');
    l_toc_sheet := l_sheet;
	/*column header creation and formatting*/
    xlsx_builder_pkg.cell(1,
                          1,
                          'Table of Content',
                          p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                                                p_bold     => true,
                                                                p_fontsize => 12),
                          p_sheet  => l_toc_sheet);

    xlsx_builder_pkg.cell(1,
                          3,
                          'Content',
                          p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                                                p_bold     => true,
                                                                p_fontsize => 10),
                          p_fillid => xlsx_builder_pkg.get_fill('solid', 'EEEEEE'),
                          p_sheet  => l_toc_sheet);

    xlsx_builder_pkg.cell(2,
                          3,
                          'Sheet Name',
                          p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                                                p_bold     => true,
                                                                p_fontsize => 10),
                          p_fillid => xlsx_builder_pkg.get_fill('solid', 'EEEEEE'),
                          p_sheet  => l_toc_sheet);

    xlsx_builder_pkg.set_column_width(
        p_col   => 1,
        p_width => 35,
        p_sheet => l_toc_sheet
    );

    xlsx_builder_pkg.set_column_width(
        p_col   => 2,
        p_width => 35,
        p_sheet => l_toc_sheet
    );
	/*create defined name for hyperlink*/
    xlsx_builder_pkg.defined_name_halo(
        p_tl_col     => 1,
        p_tl_row     => 1,
        p_br_col     => 1,
        p_br_row     => 1,
        p_name       => '_TOC',
        p_sheet_name => 'TOC',
        p_sheet      => l_toc_sheet
    );
    /*Core Processes sheet*/
    l_sheet := xlsx_builder_pkg.new_sheet('CoreProcesses');
    l_sql := 'select 
    proc.LV_NUMVAL1 "Process ID",
    proc.LV_CHARVAL1 "Process Name"
    from gom_lv proc
    where lv_refid=14
    and exists(
        select 1 from gom_wf where WF_COREPROCESS = LV_NUMVAL1 and WF_ENABLED = 1
        and WF_ID in (select L_REFID from (SELECT COLUMN_VALUE L_REFID FROM TABLE(apex_string.split('''
             || p_wf_list
             || ''','':''))))
    ) order by 1'; 
	/*Fill sheet with data base on sql query*/
    xlsx_builder_pkg.query2sheet_halo(
        p_sql          => l_sql,
        p_sheet_header => 'Core Processes',
        p_sheet_footer => 'CONFIDENTIAL'
                          || chr(13)
                          || chr(10)
                          || 'Report generated on '
                          || to_date(sysdate, 'dd-Mon-yyyy'),
        p_sheet        => l_sheet
    );
    /*Create hyperlink to TOC*/
    xlsx_builder_pkg.hyperlink(
        p_col   => 1,
        p_row   => 2,
        p_url   => '#_TOC',
        p_value => 'Back to TOC',
        p_sheet => l_sheet
    );	
	/*create defined name for TOC hyperlink*/
    xlsx_builder_pkg.defined_name_halo(
        p_tl_col     => 1,
        p_tl_row     => 1,
        p_br_col     => 1,
        p_br_row     => 1,
        p_name       => '_CoreProcesses',
        p_sheet_name => 'CoreProcesses',
        p_sheet      => l_sheet
    );
	/*TOC Entry (incl. hyperlink)*/
    xlsx_builder_pkg.cell(
        p_col    => 1,
        p_row    => l_sheet + 2,
        p_value  => 'Core Processes',
        p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                              p_fontsize => 10),
        p_sheet  => l_toc_sheet
    );

    xlsx_builder_pkg.hyperlink(
        p_col   => 2,
        p_row   => l_sheet + 2,
        p_url   => '#_CoreProcesses',
        p_value => 'CoreProcesses',
        p_sheet => l_toc_sheet
    );   
    /*END Core Processes sheet*/
    /*Workflow Overview sheet*/
    l_sheet := xlsx_builder_pkg.new_sheet('WorkflowOverview');
    l_sql := 'select 
"ASSOCIATED CORE PROCESS" "Associated Core Process", 
decode("WORKFLOW ENABLED?", ''1'', ''Yes'', ''No'') "Workflow Enabled?", 
"WORKFLOW TITLE" "Workflow Title",
"WORKFLOW ID" "Workflow ID", 
"RECORD TITLE LABEL" "Record Title Label", 
"RECORD PREFIX (10 CH MAX)" "Record Prefix (10 Ch Max)", 
decode("LOCK ON COMPLETION",  ''1'', ''Yes'', ''No'')  "Lock On Completion",
decode("INCLUDE PRODUCT", ''1'', ''Yes'', ''No'') "Fields - Include Product",
decode("INCLUDE TERRITORY",  ''1'', ''Yes'', ''No'') "Fields - Include Territory",
decode("INCLUDE STUDY",  ''1'', ''Yes'', ''No'') "Fields - Include Study",
decode("INCLUDE ORGANIZATIONAL ENTITY",  ''1'', ''Yes'', ''No'') "Fields - Include Organizational Entity",
decode("INCLUDE REPORTING DESTINATION",  ''1'', ''Yes'', ''No'') "Fields - Include Reporting Destination",
decode("INCLUDE ASSIGNED TO",  ''1'', ''Yes'', ''No'') "Fields - Include Assigned To",
decode("INCLUDE TYPE",  ''1'', ''Yes'', ''No'') "Fields - Include Type",
decode("INCLUDE DUE BY",  ''1'', ''Yes'', ''No'') "Fields - Include Due By",
decode("PERSONS",  ''1'', ''Yes'', ''No'') "Organizational Entity Tabs - Persons",
decode("AGREEMENT INFORMATION",  ''1'', ''Yes'', ''No'') "Organizational Entity Tabs - Agreement Information",
decode("REPORTING OBLIGATIONS",  ''1'', ''Yes'', ''No'') "Organizational Entity Tabs - Reporting Obligations",
decode("TERRITORIES",  ''1'', ''Yes'', ''No'') "Organizational Entity Tabs - Territories",
decode("PRODUCTS",  ''1'', ''Yes'', ''No'') "Organizational Entity Tabs - Products",
decode("STUDIES - ROLES",  ''1'', ''Yes'', ''No'') "Organizational Entity Tabs - Studies - Roles",
decode("ORGANIZATIONS",  ''1'', ''Yes'', ''No'') "Organizational Entity Tabs - Organizations",
decode("ACCESS FILTERS",  ''1'', ''Yes'', ''No'') "Tabs - Access Filters",
decode("RELATED RECORDS",  ''1'', ''Yes'', ''No'') "Tabs - Related Records" ,
decode("WORKFLOW HISTORY",  ''1'', ''Yes'', ''No'') "Tabs - Workflow History",
decode("PRINT", ''1'', ''Yes'', ''No'') "Tabs - Print",
decode("NOTIFICATIONS", ''1'', ''Yes'', ''No'') "Tabs - Notifications",
decode("SHOW OPEN (DEFAULT)", ''1'', ''Yes'', ''No'') "Show Open (Default)",
decode("SHOW COMPLETED (DEFAULT)", ''1'', ''Yes'', ''No'') "Show Completed (Default)",
"SHOW LAST (DEFAULT)" "Show Last (Default)",
"SORT ORDER (IN MENU)" "Sort Order (in Menu)"
 from VIEW_WORKFLOW_CONFIGURATION where "WORKFLOW ENABLED?" = 1
and "WORKFLOW ID" in (select L_REFID from (SELECT COLUMN_VALUE L_REFID FROM TABLE(apex_string.split('''
             || p_wf_list
             || ''','':''))))
 order by 1,6'; 
	/*Fill sheet with data base on sql query*/
    xlsx_builder_pkg.query2sheet_halo(
        p_sql          => l_sql,
        p_sheet_header => 'Workflow Overview',
        p_sheet_footer => 'CONFIDENTIAL'
                          || chr(13)
                          || chr(10)
                          || 'Report generated on '
                          || to_date(sysdate, 'dd-Mon-yyyy'),
        p_sheet        => l_sheet
    );
    /*Create hyperlink to TOC*/
    xlsx_builder_pkg.hyperlink(
        p_col   => 1,
        p_row   => 2,
        p_url   => '#_TOC',
        p_value => 'Back to TOC',
        p_sheet => l_sheet
    );	
	/*create defined name for TOC hyperlink*/
    xlsx_builder_pkg.defined_name_halo(
        p_tl_col     => 1,
        p_tl_row     => 1,
        p_br_col     => 1,
        p_br_row     => 1,
        p_name       => '_WorkflowOverview',
        p_sheet_name => 'WorkflowOverview',
        p_sheet      => l_sheet
    );
	/*TOC Entry (incl. hyperlink)*/
    xlsx_builder_pkg.cell(
        p_col    => 1,
        p_row    => l_sheet + 2,
        p_value  => 'Workflow Overview',
        p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                              p_fontsize => 10),
        p_sheet  => l_toc_sheet
    );

    xlsx_builder_pkg.hyperlink(
        p_col   => 2,
        p_row   => l_sheet + 2,
        p_url   => '#_WorkflowOverview',
        p_value => 'WorkflowOverview',
        p_sheet => l_toc_sheet
    );   
    /*END Workflow Overview sheet*/
    /*Workflow Tasks sheet*/
    l_sheet := xlsx_builder_pkg.new_sheet('WorkflowTasks');
    l_sql := 'select 
"ASSOCIATED CORE PROCESS" "Associated Core Process",
"WF_COREPROCESS" "WF Coreprocess ID",
"WORKFLOW" "Workflow",
"WF_ID" "WF ID",
"WF_DESCRIPTION" "WF Description",
"WF_TASK_ID" "WF Task ID",
"TASK" "Task",
"DESCRIPTION" "Description",
"ASSIGNEE" "Assignee",
"USERGROUP_DESCRIPTION" "Usergroup Description",
"TASK_TYPE" "Task Type",
"AUTOMATION_PROCEDURE_1" "Automation Procedure",
"AUTOMATION_PROCEDURE_2" "Additional Automation Procedure",
"LOCK RECORD" "Lock Record",
"DAYS ALLOCATED" "Days Allocated",
"ESCALATE TO" "Escalate To",
"ESCALATE AFTER" "Escalate After",
"KPI HIGH" "KPI High",
"KPI LOW" "KPI Low",
"ACTION_LIST" "Action List",
"DUE SOON NOTIFICATION (DAYS)" "Due Soon Notification (days)",
"NOT_LAST_STEP" "Not Last Step",
"WF_TASK_CONDITION" "WF Task Condition",
"FORMS" "Forms"
from VIEW_WORKFLOW_TASK_CONFIGURATION_OVERVIEW 
where wf_id in (select L_REFID from (SELECT COLUMN_VALUE L_REFID FROM TABLE(apex_string.split('''
             || p_wf_list
             || ''','':''))))
order by 1,3,6'; 
	/*Fill sheet with data base on sql query*/
    xlsx_builder_pkg.query2sheet_halo(
        p_sql          => l_sql,
        p_sheet_header => 'Workflow Tasks',
        p_sheet_footer => 'CONFIDENTIAL'
                          || chr(13)
                          || chr(10)
                          || 'Report generated on '
                          || to_date(sysdate, 'dd-Mon-yyyy'),
        p_sheet        => l_sheet
    );
    /*Create hyperlink to TOC*/
    xlsx_builder_pkg.hyperlink(
        p_col   => 1,
        p_row   => 2,
        p_url   => '#_TOC',
        p_value => 'Back to TOC',
        p_sheet => l_sheet
    );	
	/*create defined name for TOC hyperlink*/
    xlsx_builder_pkg.defined_name_halo(
        p_tl_col     => 1,
        p_tl_row     => 1,
        p_br_col     => 1,
        p_br_row     => 1,
        p_name       => '_WorkflowTasks',
        p_sheet_name => 'WorkflowTasks',
        p_sheet      => l_sheet
    );
	/*TOC Entry (incl. hyperlink)*/
    xlsx_builder_pkg.cell(
        p_col    => 1,
        p_row    => l_sheet + 2,
        p_value  => 'Workflow Tasks',
        p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                              p_fontsize => 10),
        p_sheet  => l_toc_sheet
    );

    xlsx_builder_pkg.hyperlink(
        p_col   => 2,
        p_row   => l_sheet + 2,
        p_url   => '#_WorkflowTasks',
        p_value => 'WorkflowTasks',
        p_sheet => l_toc_sheet
    );   
    /*END Workflow Tasks sheet*/
    /*Task Notifications sheet*/
    l_sheet := xlsx_builder_pkg.new_sheet('TaskNotifications');
    l_sql := 'select 
(select PROCESS from gom_wf, GOM_WF_TASKS, VIEW_PROCESSES where process_id = GOM_WF.WF_COREPROCESS and GOM_WF_TASKS.WF_ID = GOM_WF.WF_ID AND GOM_WF_TASKS.WF_TASK_ID = NVL(VT.wf_task_id, -1) and ROWNUM = 1) "Core Process",
(select GOM_WF.WF_COREPROCESS from gom_wf, GOM_WF_TASKS where GOM_WF_TASKS.WF_ID = GOM_WF.WF_ID AND GOM_WF_TASKS.WF_TASK_ID = NVL(VT.wf_task_id, -1) and ROWNUM = 1) "Core Process ID",
(select WF_NAME from gom_wf, GOM_WF_TASKS where GOM_WF_TASKS.WF_ID = GOM_WF.WF_ID AND GOM_WF_TASKS.WF_TASK_ID = NVL(VT.wf_task_id, -1) and ROWNUM = 1) "Workflow",
(select WF_TASK_NAME from GOM_WF_TASKS where GOM_WF_TASKS.WF_TASK_ID = NVL(VT.wf_task_id, -1)) "Workflow Task",
VT.USER_GROUP "User Group",
VT.CREATOR	"Assignee",
VT.WHERE_CLAUSE "Filter",
VT.IN_APP "Notify In App?",
VT.TYPE "Type",
VT.NOTIFICATION_MESSAGE "Message",
VT.MAIL_SUBJECT "Subject",
VT.REROUTED "Rerouted",
VT.ROUTEBACK "Routeback"
from VIEW_WF_TASK_NOTIFICATIONS VT
where wf_task_id in (select wf_task_id from gom_wf_tasks where wf_id in (select L_REFID from (SELECT COLUMN_VALUE L_REFID FROM TABLE(apex_string.split('''
             || p_wf_list
             || ''','':'')))) and nvl(WF_TASK_DISABLED,0)=0)
ORDER BY 1,3'; 
	/*Fill sheet with data base on sql query*/
    xlsx_builder_pkg.query2sheet_halo(
        p_sql          => l_sql,
        p_sheet_header => 'Task Notifications',
        p_sheet_footer => 'CONFIDENTIAL'
                          || chr(13)
                          || chr(10)
                          || 'Report generated on '
                          || to_date(sysdate, 'dd-Mon-yyyy'),
        p_sheet        => l_sheet
    );
    /*Create hyperlink to TOC*/
    xlsx_builder_pkg.hyperlink(
        p_col   => 1,
        p_row   => 2,
        p_url   => '#_TOC',
        p_value => 'Back to TOC',
        p_sheet => l_sheet
    );	
	/*create defined name for TOC hyperlink*/
    xlsx_builder_pkg.defined_name_halo(
        p_tl_col     => 1,
        p_tl_row     => 1,
        p_br_col     => 1,
        p_br_row     => 1,
        p_name       => '_TaskNotifications',
        p_sheet_name => 'TaskNotifications',
        p_sheet      => l_sheet
    );
	/*TOC Entry (incl. hyperlink)*/
    xlsx_builder_pkg.cell(
        p_col    => 1,
        p_row    => l_sheet + 2,
        p_value  => 'Task Notifications',
        p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                              p_fontsize => 10),
        p_sheet  => l_toc_sheet
    );

    xlsx_builder_pkg.hyperlink(
        p_col   => 2,
        p_row   => l_sheet + 2,
        p_url   => '#_TaskNotifications',
        p_value => 'TaskNotifications',
        p_sheet => l_toc_sheet
    );   
    /*END Task Notifications sheet*/
    /*Workflow Usergroups sheet*/
    l_sheet := xlsx_builder_pkg.new_sheet('WorkflowUsergroups');
    l_sql := 'select 
proc.LV_NUMVAL1 PROCESS_ID,
proc.LV_CHARVAL1 PROCESS_NAME,
wf.WF_ID,
wf.WF_NAME,
ug.usergroup_name
from gom_lv proc,
gom_wf wf,
gom_lv proc_sort,
gom_usergroups ug
where 
wf.WF_ENABLED = 1
and wf.WF_COREPROCESS = proc.LV_NUMVAL1
and proc.lv_refid = 14
and proc.LV_NUMVAL1 = proc_sort.LV_NUMVAL3
and proc_sort.lv_refid = 4
and exists(select 1 from gom_wf_tasks gt where gt.wf_id = wf.WF_ID
and nvl(gt.WF_TASK_DISABLED, 0) = 0  
and (ug.USERGROUP_ID = gt.WF_TASK_ASSIGNMENT_1 
--or UPPER(ug.USERGROUP_NAME) = ''GLOBAL ADMIN''
))
and wf.WF_ID in (select L_REFID from (SELECT COLUMN_VALUE L_REFID FROM TABLE(apex_string.split('''
             || p_wf_list
             || ''','':''))))
order by 1,3,5'; 
	/*Fill sheet with data base on sql query*/
    xlsx_builder_pkg.query2sheet_halo(
        p_sql          => l_sql,
        p_sheet_header => 'Workflow Usergroups',
        p_sheet_footer => 'CONFIDENTIAL'
                          || chr(13)
                          || chr(10)
                          || 'Report generated on '
                          || to_date(sysdate, 'dd-Mon-yyyy'),
        p_sheet        => l_sheet
    );
    /*Create hyperlink to TOC*/
    xlsx_builder_pkg.hyperlink(
        p_col   => 1,
        p_row   => 2,
        p_url   => '#_TOC',
        p_value => 'Back to TOC',
        p_sheet => l_sheet
    );	
	/*create defined name for TOC hyperlink*/
    xlsx_builder_pkg.defined_name_halo(
        p_tl_col     => 1,
        p_tl_row     => 1,
        p_br_col     => 1,
        p_br_row     => 1,
        p_name       => '_WorkflowUsergroups',
        p_sheet_name => 'WorkflowUsergroups',
        p_sheet      => l_sheet
    );
	/*TOC Entry (incl. hyperlink)*/
    xlsx_builder_pkg.cell(
        p_col    => 1,
        p_row    => l_sheet + 2,
        p_value  => 'Workflow Usergroups',
        p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                              p_fontsize => 10),
        p_sheet  => l_toc_sheet
    );

    xlsx_builder_pkg.hyperlink(
        p_col   => 2,
        p_row   => l_sheet + 2,
        p_url   => '#_WorkflowUsergroups',
        p_value => 'WorkflowUsergroups',
        p_sheet => l_toc_sheet
    );   
    /*END Workflow Usergroups sheet*/
    /*Workflow Users sheet*/
    l_sheet := xlsx_builder_pkg.new_sheet('WorkflowUsers');
    l_sql := 'select 
proc.LV_NUMVAL1 PROCESS_ID,
proc.LV_CHARVAL1 PROCESS_NAME,
wf.WF_ID,
wf.WF_NAME,
(select listagg(distinct assignee.usergroup_name,''; '')
from gom_wf_tasks gt, gom_usergroups assignee
where gt.wf_id = wf.WF_ID
and nvl(gt.WF_TASK_DISABLED, 0) = 0  
and assignee.USERGROUP_ID = gt.WF_TASK_ASSIGNMENT_1 
--or UPPER(assignee.USERGROUP_NAME) = ''GLOBAL ADMIN''
) WF_ACCESS_USER_GROUPS,
gu.USER_LOGIN_ID,
(select listagg(ug.USERGROUP_NAME,''; '') from GOM_USERS_IN_GROUPS gg, gom_usergroups ug where ug.USERGROUP_ID = gg.USERS_IN_GROUPS_USERGROUP_ID and gg.users_in_groups_user_id = gu.USER_LOGIN_ID) USER_IN_GROUPS
from gom_lv proc,
gom_wf wf,
gom_lv proc_sort,
gom_users gu
where 
wf.WF_ENABLED = 1
and wf.WF_COREPROCESS = proc.LV_NUMVAL1
and proc.lv_refid = 14
and proc.LV_NUMVAL1 = proc_sort.LV_NUMVAL3
and proc_sort.lv_refid = 4
and (
   exists(select 1 from gom_wf_tasks gt, GOM_USERS_IN_GROUPS gg where gt.wf_id = wf.WF_ID
            and nvl(gt.WF_TASK_DISABLED, 0) = 0  
            and gg.USERS_IN_GROUPS_USERGROUP_ID = GT.WF_TASK_ASSIGNMENT_1
            and gg.users_in_groups_user_id = gu.user_login_id)
   and nvl(gu.deleted,0) = 0
--or exists(select 1 from GOM_USERS_IN_GROUPS gg, gom_usergroups ug where gg.users_in_groups_user_id = gu.user_login_id and ug.USERGROUP_ID = gg.USERS_IN_GROUPS_USERGROUP_ID and UPPER(ug.USERGROUP_NAME) = ''GLOBAL ADMIN'')
)
and wf.WF_ID in (select L_REFID from (SELECT COLUMN_VALUE L_REFID FROM TABLE(apex_string.split('''
             || p_wf_list
             || ''','':''))))
order by 1,3,6'; 
	/*Fill sheet with data base on sql query*/
    xlsx_builder_pkg.query2sheet_halo(
        p_sql          => l_sql,
        p_sheet_header => 'Workflow Users',
        p_sheet_footer => 'CONFIDENTIAL'
                          || chr(13)
                          || chr(10)
                          || 'Report generated on '
                          || to_date(sysdate, 'dd-Mon-yyyy'),
        p_sheet        => l_sheet
    );
    /*Create hyperlink to TOC*/
    xlsx_builder_pkg.hyperlink(
        p_col   => 1,
        p_row   => 2,
        p_url   => '#_TOC',
        p_value => 'Back to TOC',
        p_sheet => l_sheet
    );	
	/*create defined name for TOC hyperlink*/
    xlsx_builder_pkg.defined_name_halo(
        p_tl_col     => 1,
        p_tl_row     => 1,
        p_br_col     => 1,
        p_br_row     => 1,
        p_name       => '_WorkflowUsers',
        p_sheet_name => 'WorkflowUsers',
        p_sheet      => l_sheet
    );
	/*TOC Entry (incl. hyperlink)*/
    xlsx_builder_pkg.cell(
        p_col    => 1,
        p_row    => l_sheet + 2,
        p_value  => 'Workflow Users',
        p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                              p_fontsize => 10),
        p_sheet  => l_toc_sheet
    );

    xlsx_builder_pkg.hyperlink(
        p_col   => 2,
        p_row   => l_sheet + 2,
        p_url   => '#_WorkflowUsers',
        p_value => 'WorkflowUsers',
        p_sheet => l_toc_sheet
    );   
    /*END Workflow Users sheet*/
    /*Usergroup Users sheet*/
    l_sheet := xlsx_builder_pkg.new_sheet('UsergroupUsers');
    l_sql := 'select ug.USERGROUP_NAME,gg.users_in_groups_user_id,decode(USERS_IN_GROUPS_READONLY,1,''Yes'',''No'') READONLY
from GOM_USERS_IN_GROUPS gg, gom_usergroups ug 
where ug.USERGROUP_ID = gg.USERS_IN_GROUPS_USERGROUP_ID 
and ug.USERGROUP_ID in (select assignee.USERGROUP_ID
from gom_wf_tasks gt, gom_usergroups assignee
where nvl(gt.WF_TASK_DISABLED, 0) = 0  
and (assignee.USERGROUP_ID = gt.WF_TASK_ASSIGNMENT_1 
and exists (select 1 from gom_users where USER_LOGIN_ID = gg.users_in_groups_user_id and nvl(deleted,0) = 0)
--or UPPER(assignee.USERGROUP_NAME) = ''GLOBAL ADMIN''
)
and gt.WF_ID in (select L_REFID from (SELECT COLUMN_VALUE L_REFID FROM TABLE(apex_string.split('''
             || p_wf_list
             || ''','':''))))
)
order by 1,2'; 
	/*Fill sheet with data base on sql query*/
    xlsx_builder_pkg.query2sheet_halo(
        p_sql          => l_sql,
        p_sheet_header => 'Usergroup Users',
        p_sheet_footer => 'CONFIDENTIAL'
                          || chr(13)
                          || chr(10)
                          || 'Report generated on '
                          || to_date(sysdate, 'dd-Mon-yyyy'),
        p_sheet        => l_sheet
    );
    /*Create hyperlink to TOC*/
    xlsx_builder_pkg.hyperlink(
        p_col   => 1,
        p_row   => 2,
        p_url   => '#_TOC',
        p_value => 'Back to TOC',
        p_sheet => l_sheet
    );	
	/*create defined name for TOC hyperlink*/
    xlsx_builder_pkg.defined_name_halo(
        p_tl_col     => 1,
        p_tl_row     => 1,
        p_br_col     => 1,
        p_br_row     => 1,
        p_name       => '_UsergroupUsers',
        p_sheet_name => 'UsergroupUsers',
        p_sheet      => l_sheet
    );
	/*TOC Entry (incl. hyperlink)*/
    xlsx_builder_pkg.cell(
        p_col    => 1,
        p_row    => l_sheet + 2,
        p_value  => 'Usergroup Users',
        p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                              p_fontsize => 10),
        p_sheet  => l_toc_sheet
    );

    xlsx_builder_pkg.hyperlink(
        p_col   => 2,
        p_row   => l_sheet + 2,
        p_url   => '#_UsergroupUsers',
        p_value => 'UsergroupUsers',
        p_sheet => l_toc_sheet
    );   
    /*END Usergroup Users sheet*/
    /*User Details sheet*/
    l_sheet := xlsx_builder_pkg.new_sheet('UserDetails');
    l_sql := 'select 
USER_ID, 
USER_LOGIN_ID, 
USER_FULLNAME, 
ORGENTITY USER_ORGENTITY, 
USER_TYPE, 
REGION, 
TERRITORY, 
USER_EMAIL, 
USER_PHONE, 
USER_FAX, 
USER_MOBILE, 
USER_COMMENT, 
decode(EMAIL_NOTIFICATION,1,''Yes'',''No'') EMAIL_NOTIFICATION, 
USER_MAX_ASSIGN,
USER_CREATETIME, 
USER_LASTCHANGED,
USER_LOCKED
from VIEW_GOM_USERS vu
where
(
   exists(select 1 from gom_wf_tasks gt, GOM_USERS_IN_GROUPS gg where
            nvl(gt.WF_TASK_DISABLED, 0) = 0  
            and gg.USERS_IN_GROUPS_USERGROUP_ID = GT.WF_TASK_ASSIGNMENT_1
            and gg.users_in_groups_user_id = vu.user_login_id
          and gt.WF_ID in (select L_REFID from (SELECT COLUMN_VALUE L_REFID FROM TABLE(apex_string.split('''
             || p_wf_list
             || ''','':''))))
            )
   and nvl(vu.deleted,0) = 0
--or exists(select 1 from GOM_USERS_IN_GROUPS gg, gom_usergroups ug where gg.users_in_groups_user_id = vu.user_login_id and ug.USERGROUP_ID = gg.USERS_IN_GROUPS_USERGROUP_ID and UPPER(ug.USERGROUP_NAME) = ''GLOBAL ADMIN'')
)'; 
	/*Fill sheet with data base on sql query*/
    xlsx_builder_pkg.query2sheet_halo(
        p_sql          => l_sql,
        p_sheet_header => 'User Details',
        p_sheet_footer => 'CONFIDENTIAL'
                          || chr(13)
                          || chr(10)
                          || 'Report generated on '
                          || to_date(sysdate, 'dd-Mon-yyyy'),
        p_sheet        => l_sheet
    );
    /*Create hyperlink to TOC*/
    xlsx_builder_pkg.hyperlink(
        p_col   => 1,
        p_row   => 2,
        p_url   => '#_TOC',
        p_value => 'Back to TOC',
        p_sheet => l_sheet
    );	
	/*create defined name for TOC hyperlink*/
    xlsx_builder_pkg.defined_name_halo(
        p_tl_col     => 1,
        p_tl_row     => 1,
        p_br_col     => 1,
        p_br_row     => 1,
        p_name       => '_UserDetails',
        p_sheet_name => 'UserDetails',
        p_sheet      => l_sheet
    );
	/*TOC Entry (incl. hyperlink)*/
    xlsx_builder_pkg.cell(
        p_col    => 1,
        p_row    => l_sheet + 2,
        p_value  => 'User Details',
        p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                              p_fontsize => 10),
        p_sheet  => l_toc_sheet
    );

    xlsx_builder_pkg.hyperlink(
        p_col   => 2,
        p_row   => l_sheet + 2,
        p_url   => '#_UserDetails',
        p_value => 'UserDetails',
        p_sheet => l_toc_sheet
    );   
    /*END User Details sheet*/
    /*Workflow Templates sheet*/
    l_sheet := xlsx_builder_pkg.new_sheet('WorkflowTemplates');
    l_sql := 'select VP.PROCESS, VP.PROCESS_ID, GW.WF_NAME, GW.WF_ID, GT.TEMPLATE_NAME, GT.FILENAME, GT.ID TEMPLATE_ID
from VIEW_PROCESSES VP, GOM_WF GW, GOM_TEMPLATES GT
where VP.PROCESS_ID = GW.WF_COREPROCESS
and(GW.WF_COREPROCESS = GT.PROCESS_ID OR GT.PROCESS_ID IS NULL)
and (GW.WF_ID = GT.WORKFLOW_ID OR GT.WORKFLOW_ID IS NULL)
and WF_ID in (select L_REFID from (SELECT COLUMN_VALUE L_REFID FROM TABLE(apex_string.split('''
             || p_wf_list
             || ''','':''))))
order by 1,3,5'; 
	/*Fill sheet with data base on sql query*/
    xlsx_builder_pkg.query2sheet_halo(
        p_sql          => l_sql,
        p_sheet_header => 'Workflow Templates',
        p_sheet_footer => 'CONFIDENTIAL'
                          || chr(13)
                          || chr(10)
                          || 'Report generated on '
                          || to_date(sysdate, 'dd-Mon-yyyy'),
        p_sheet        => l_sheet
    );
    /*Create hyperlink to TOC*/
    xlsx_builder_pkg.hyperlink(
        p_col   => 1,
        p_row   => 2,
        p_url   => '#_TOC',
        p_value => 'Back to TOC',
        p_sheet => l_sheet
    );	
	/*create defined name for TOC hyperlink*/
    xlsx_builder_pkg.defined_name_halo(
        p_tl_col     => 1,
        p_tl_row     => 1,
        p_br_col     => 1,
        p_br_row     => 1,
        p_name       => '_WorkflowTemplates',
        p_sheet_name => 'WorkflowTemplates',
        p_sheet      => l_sheet
    );
	/*TOC Entry (incl. hyperlink)*/
    xlsx_builder_pkg.cell(
        p_col    => 1,
        p_row    => l_sheet + 2,
        p_value  => 'Workflow Templates',
        p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                              p_fontsize => 10),
        p_sheet  => l_toc_sheet
    );

    xlsx_builder_pkg.hyperlink(
        p_col   => 2,
        p_row   => l_sheet + 2,
        p_url   => '#_WorkflowTemplates',
        p_value => 'WorkflowTemplates',
        p_sheet => l_toc_sheet
    );   
    /*END Workflow Templates sheet*/
    /*Template Details sheet*/
    l_sheet := xlsx_builder_pkg.new_sheet('TemplateDetails');
    l_sql := 'select  
gt.TEMPLATE_NAME,
gtp.TEMPLATE_ID,
gtp.TEMPLATE_PLACEHOLDER,
decode(gtp.PLACEHOLDER_TYPE,3,''Single value (parameter)'',4,''Table (JSON)'',2,''Table (Interactive Report)'',5,''HTML Letter template'',''N/A'') PLACEHOLDER_TYPE,
gtp.PLACEHOLDER_DATA,
gtp.PLACEHOLDER_IR_PAGE_ID,
gtp.PLACEHOLDER_IR_REGION_ID,
gtp.PLACEHOLDER_IR_SAVED_REPORT,
gtp.PLACEHOLDER_IR_PARAMETERS
from GOM_TEMPLATE_PARAMETERS gtp, gom_templates gt
WHERE gtp.TEMPLATE_ID = gt.ID
and exists(
select 1
from VIEW_PROCESSES VP, GOM_WF GW
where VP.PROCESS_ID = GW.WF_COREPROCESS
and(GW.WF_COREPROCESS = GT.PROCESS_ID OR GT.PROCESS_ID IS NULL)
and (GW.WF_ID = GT.WORKFLOW_ID OR GT.WORKFLOW_ID IS NULL)
and WF_ID in (select L_REFID from (SELECT COLUMN_VALUE L_REFID FROM TABLE(apex_string.split('''
             || p_wf_list
             || ''','':''))))
)
order by 1,3'; 
	/*Fill sheet with data base on sql query*/
    xlsx_builder_pkg.query2sheet_halo(
        p_sql          => l_sql,
        p_sheet_header => 'Template Details',
        p_sheet_footer => 'CONFIDENTIAL'
                          || chr(13)
                          || chr(10)
                          || 'Report generated on '
                          || to_date(sysdate, 'dd-Mon-yyyy'),
        p_sheet        => l_sheet
    );
    /*Create hyperlink to TOC*/
    xlsx_builder_pkg.hyperlink(
        p_col   => 1,
        p_row   => 2,
        p_url   => '#_TOC',
        p_value => 'Back to TOC',
        p_sheet => l_sheet
    );	
	/*create defined name for TOC hyperlink*/
    xlsx_builder_pkg.defined_name_halo(
        p_tl_col     => 1,
        p_tl_row     => 1,
        p_br_col     => 1,
        p_br_row     => 1,
        p_name       => '_TemplateDetails',
        p_sheet_name => 'TemplateDetails',
        p_sheet      => l_sheet
    );
	/*TOC Entry (incl. hyperlink)*/
    xlsx_builder_pkg.cell(
        p_col    => 1,
        p_row    => l_sheet + 2,
        p_value  => 'Template Details',
        p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                              p_fontsize => 10),
        p_sheet  => l_toc_sheet
    );

    xlsx_builder_pkg.hyperlink(
        p_col   => 2,
        p_row   => l_sheet + 2,
        p_url   => '#_TemplateDetails',
        p_value => 'TemplateDetails',
        p_sheet => l_toc_sheet
    );   
    /*END Template Details sheet*/
    /*Task Form Details sheet*/
    l_sheet := xlsx_builder_pkg.new_sheet('TaskFormDetails');
    l_sql := 'select 
lv.lv_charval1 "Task Action Name",
lv.lv_numval3 "Form Page ID",
pi.page_name "Form Page Name",
pi.region "Page Region Name",
pi.DISPLAY_SEQUENCE "Display Sequence",
pi.item_name "Field Name", 
pi.label "Field Label",
pi.display_as "Field Type",
pi.item_source_type "Field Source Type", 
pi.item_source "Field Source",
pi.LOV_NAMED_LOV "Apex LOV Name",
replace(replace(pi.LOV_DEFINITION,chr(2),''''),chr(1),'''') "Apex LOV Definition",
case when INSTR(upper(pi.LOV_DEFINITION),''LV_REFID'')>0 then 
regexp_substr(SUBSTR(upper(pi.LOV_DEFINITION), INSTR(upper(pi.LOV_DEFINITION), ''LV_REFID'') + 8), ''[0-9]+'')
end  "HALO LV ID",
(SELECT LV_CHARVAL1 FROM GOM_lV WHERE LV_REFID = 15 and LV_NUMVAL1 =
(case when INSTR(upper(pi.LOV_DEFINITION),''LV_REFID'')>0 then 
regexp_substr(SUBSTR(upper(pi.LOV_DEFINITION), INSTR(upper(pi.LOV_DEFINITION), ''LV_REFID'') + 8), ''[0-9]+'')
end)) "HALO LV Name",
listagg(pr.PROCESS ||'' | ''|| wf.WF_NAME ||'' | ''|| ta.WF_TASK_NAME ,''; '' on overflow truncate) "Task Action Location(s)"
from VIEW_PROCESSES pr
join GOM_WF wf on wf.WF_COREPROCESS = pr.PROCESS_ID
join GOM_WF_TASKS ta on ta.WF_ID = wf.WF_ID
join gom_wf_task_actions ga on ta.wf_task_id = ga.wf_task_id  
join gom_lv lv on ga.wf_task_action_id = lv.lv_numval1  and lv.lv_refid = 9 
join apex_application_page_items pi on pi.application_id = 100 and pi.page_id = lv.lv_numval3
where wf.WF_ENABLED=1
and nvl(ta.WF_TASK_DISABLED, 0) = 0
and lv.lv_numval2 = 1
and pi.display_as <> ''Hidden''
and wf.WF_ID in (select L_REFID from (SELECT COLUMN_VALUE L_REFID FROM TABLE(apex_string.split('''
             || p_wf_list
             || ''','':''))))
group by lv.lv_charval1 ,
lv.lv_numval3 ,
pi.page_name,
pi.page_id,
pi.region,
pi.DISPLAY_SEQUENCE,
pi.item_name, 
pi.label,
pi.display_as,
pi.item_source_type, 
pi.item_source,
pi.LOV_NAMED_LOV,
pi.LOV_DEFINITION,
case when INSTR(upper(pi.LOV_DEFINITION),''LV_REFID'')>0 then 
regexp_substr(SUBSTR(upper(pi.LOV_DEFINITION), INSTR(upper(pi.LOV_DEFINITION), ''LV_REFID'') + 8), ''[0-9]+'')
end
order by lv.lv_numval3,page_id,pi.region,pi.DISPLAY_SEQUENCE,item_source'; 
	/*Fill sheet with data base on sql query*/
    xlsx_builder_pkg.query2sheet_halo(
        p_sql          => l_sql,
        p_sheet_header => 'Task Form Details',
        p_sheet_footer => 'CONFIDENTIAL'
                          || chr(13)
                          || chr(10)
                          || 'Report generated on '
                          || to_date(sysdate, 'dd-Mon-yyyy'),
        p_sheet        => l_sheet
    );
    /*Create hyperlink to TOC*/
    xlsx_builder_pkg.hyperlink(
        p_col   => 1,
        p_row   => 2,
        p_url   => '#_TOC',
        p_value => 'Back to TOC',
        p_sheet => l_sheet
    );	
	/*create defined name for TOC hyperlink*/
    xlsx_builder_pkg.defined_name_halo(
        p_tl_col     => 1,
        p_tl_row     => 1,
        p_br_col     => 1,
        p_br_row     => 1,
        p_name       => '_TaskFormDetails',
        p_sheet_name => 'TaskFormDetails',
        p_sheet      => l_sheet
    );
	/*TOC Entry (incl. hyperlink)*/
    xlsx_builder_pkg.cell(
        p_col    => 1,
        p_row    => l_sheet + 2,
        p_value  => 'Task Form Details',
        p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                              p_fontsize => 10),
        p_sheet  => l_toc_sheet
    );

    xlsx_builder_pkg.hyperlink(
        p_col   => 2,
        p_row   => l_sheet + 2,
        p_url   => '#_TaskFormDetails',
        p_value => 'TaskFormDetails',
        p_sheet => l_toc_sheet
    );   
    /*END Task Form Details sheet*/
/*TEST*/
/*L_SHEET:=xlsx_builder_pkg.new_sheet('TEST');
 L_SQL := 'select * from (' 
            || GOM_GET_IR_SQL(86,'Workflow overview - Tasks') 
            || ') where "Wf Id" in (select L_REFID from (SELECT COLUMN_VALUE L_REFID FROM TABLE(apex_string.split('''||p_wf_list||''','':''))))';
 xlsx_builder_pkg.query2sheet_halo(p_sql => L_SQL, p_sheet_header => 'TEST', p_sheet_footer => 'CONFIDENTIAL'||chr(13) || chr(10)||'Report generated on '||to_date(sysdate,'dd-Mon-yyyy'), p_sheet => L_SHEET);
 xlsx_builder_pkg.cell (
    p_col => 1
    ,p_row => 2 
    ,p_value => L_SQL
    ,p_fontid => xlsx_builder_pkg.get_font('Calibri', p_fontsize => 8)
    ,p_sheet => L_SHEET);*/
/*end TEST*/
    /*TOC sheet footer*/
    xlsx_builder_pkg.cell(1,
                          l_sheet + 5,
                          'CONFIDENTIAL'
                          || chr(13)
                          || chr(10)
                          || 'Report generated on '
                          || to_date(sysdate,
                          'dd-Mon-yyyy'),
                          p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                                                p_bold     => true,
                                                                p_fontsize => 8),
                          p_sheet  => l_toc_sheet);

    l_blob := xlsx_builder_pkg.finish;
    return l_blob;
end;
/


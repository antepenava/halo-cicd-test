-- liquibase formatted sql
-- changeset HALO:1764329075309 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_systembaseline.sql
-- sqlcl_snapshot src/database/halo/views/view_systembaseline.sql:null:ea93c7b7052f0a403f48735ad398176dd836c380:create

create or replace force editionable view halo.view_systembaseline (
    baseline_area,
    baseline_item,
    baseline_md5,
    area,
    item,
    md5,
    baselinecheck,
    timestamp,
    baseline
) as
    select
        sb.area baseline_area,
        sb.item baseline_item,
        sb.md5  baseline_md5,
        cs.area,
        cs.item,
        cs.md5,
        case
            when cs.md5 = sb.md5 then
                'OK'
            when cs.md5 is null then
                'MISSING OBJECT'
            when sb.md5 is null then
                'ADDITIONAL OBJECT'
            else
                'MISMATCH'
        end     baselinecheck,
        timestamp,
        sb.baseline
    from
        gom_system_baseline sb
        full outer join ( (
            select
                area,
                item,
                md5
            from
                (
                    select
                        'LOV'                                                  area,
                        list_of_values_name                                    item,
                        standard_hash(lov_type || list_of_values_query, 'MD5') md5
                    from
                        apex_application_lovs
                    where
                        application_id = v('APP_ID')
                    union all
                    select
                        'PAGES'                             area,
                        page_id
                        || ' '
                        || page_name                        item,
                        standard_hash(page_mode
                                      || page_id
                                      || page_access_protection
                                      || navigation_list
                                      || navigation_list_template
                                      || navigation_list_position, 'MD5') md5
                    from
                        apex_application_pages
                    where
                            application_id = v('APP_ID')
                        and page_name not like '%OBSOLETE%'
                        and application_name like '%HALO%'
                    union all
                    select
                        'ITEMS'                area,
                        page_name
                        || ' '
                        || item_name           item,
                        standard_hash(item_name
                                      || display_as
                                      || display_sequence
                                      || item_protection_level
                                      || lov_definition
                                      || item_source, 'MD5') md5
                    from
                        apex_application_page_items
                    where
                            application_id = v('APP_ID')
                        and page_name not like '%OBSOLETE%'
                    union all
                    select
                        'COMPUTATIONS'                          area,
                        computation_item
                        || ' '
                        || computation_point                    item,
                        standard_hash(computation_point, 'MD5') md5
                    from
                        apex_application_computations
                    where
                        application_name like '%HALO%'
                    union all
                    select
                        object_type,
                        object_name item,
                        standard_hash(
                            trim(to_char(dll)),
                            'MD5'
                        )           md5
                    from
                        (
                            select
                                owner,
                                object_type,
                                object_name,
                                replace(
                                    dbms_lob.substr(
                                        dbms_metadata.get_ddl(object_type, object_name, owner),
                                        3500,
                                        1
                                    ),
                                    '"'
                                    || owner
                                    || '"',
                                    '"HALO"'
                                ) dll
                            from
                                sys.all_objects
                            where
                                    owner = 'HALO'
                                and object_type in ( 'FUNCTION', 'PROCEDURE', 'PACKAGE', 'TRIGGER' )
                        )
                    union all
                    select
                        'WORKFLOW TASKS'   area,
                        gw.wf_name
                        || ' > '
                        || gt.wf_task_name item,
                        standard_hash(gt.wf_id
                                      || gt.wf_task_allowdateoverride
                                      || gt.wf_task_allow_attachments
                                      || gt.wf_task_allow_routetocomplete
                                      || gt.wf_task_allow_sendback
                                      || gt.wf_task_assignment_1
                                      || gt.wf_task_bot_function
                                      || gt.wf_task_daysallocated
                                      || gt.wf_task_description
                                      || gt.wf_task_escalatedays
                                      || gt.wf_task_escalation
                                      || gt.wf_task_escalation_workflow
                                      || gt.wf_task_id
                                      || gt.wf_task_kpi_high
                                      || gt.wf_task_kpi_low
                                      || gt.wf_task_lock_proc_rec
                                      || gt.wf_task_name
                                      || gt.wf_task_sortorder
                                      || gt.wf_task_type, 'MD5')
                    from
                             gom_wf gw
                        join gom_wf_tasks gt on gt.wf_id = gw.wf_id
                    union all
                    select
                        'WORKFLOWS' area,
                        wf_name     item,
                        standard_hash(wf_id
                                      || wf_name
                                      || wf_owner_id
                                      || wf_recordprefix
                                      || wf_coreprocess
                                      || wf_process_workflow_allocation
                                      || wf_kpi_low
                                      || wf_kpi_high
                                      || wf_sortorder
                                      || wf_lock_proc_rec_on_complete
                                      || wf_enabled
                                      || wf_link_study
                                      || wf_link_product
                                      || wf_link_orgentity
                                      || wf_link_territory
                                      || wf_link_type
                                      || wf_link_reportingdestination
                                      || wf_link_dueby
                                      || wf_link_customercomplaint
                                      || wf_link_medinfo
                                      || wf_childform
                                      || wf_link_assignedto
                                      || wf_record_details
                                      || wf_basic_information
                                      || wf_workflow_actions
                                      || wf_child_records
                                      || wf_access_filters, 'MD5')
                    from
                        gom_wf
                    union all
                    select
                        'ROLES'        area,
                        usergroup_name item,
                        standard_hash(usergroup_name
                                      || usergroup_processid
                                      || usergroup_limit_to_group, 'MD5')
                    from
                        gom_usergroups
                    union all
                    select
                        'SYSTEM CONFIGURATION' area,
                        lv_charval1
                        || ' > '
                        || lv_charval3         item,
                        standard_hash(
                            nvl(lv_charval2, '-'),
                            'MD5'
                        )
                    from
                        gom_lv
                    where
                        lv_refid = 45
                    union all
                    select
                        'TABLES'   area,
                        table_name item,
                        standard_hash(cols, 'MD5')
                    from
                        (
                            select
                                table_name,
                                listagg(column_name
                                        || '('
                                        || data_type
                                        || ' '
                                        || data_length
                                        || ')', ', ') within group(
                                order by
                                    column_id asc
                                ) cols
                            from
                                all_tab_columns
                            where
                                owner = 'HALO'
                            group by
                                table_name
                        )
                )
        ) ) cs on cs.area = sb.area
                  and cs.item = sb.item;


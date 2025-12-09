-- liquibase formatted sql
-- changeset HALO:1764329077692 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_workflow_configuration.sql
-- sqlcl_snapshot src/database/halo/views/view_workflow_configuration.sql:null:fd643d4f6db8fdc13ec17d2eac88ffcbcb54afa4:create

create or replace force editionable view halo.view_workflow_configuration (
    "WORKFLOW ID",
    "LOCK ON COMPLETION",
    "INCLUDE PRODUCT",
    "INCLUDE TERRITORY",
    "INCLUDE STUDY",
    "INCLUDE ORGANIZATIONAL ENTITY",
    "INCLUDE REPORTING DESTINATION",
    "INCLUDE ASSIGNED TO",
    "INCLUDE TYPE",
    "INCLUDE DUE BY",
    persons,
    "AGREEMENT INFORMATION",
    "REPORTING OBLIGATIONS",
    territories,
    products,
    "STUDIES - ROLES",
    organizations,
    benchmarking,
    "SORT ORDER (IN MENU)",
    "PROCESS KPI HIGH",
    "PROCESS KPI LOW",
    "WORKFLOW ENABLED?",
    "WORKFLOW TITLE",
    "RECORD TITLE LABEL",
    "WORKFLOW OWNER",
    "RECORD PREFIX (10 CH MAX)",
    "ASSOCIATED CORE PROCESS",
    "RECORD INFORMATION",
    "RECORD DETAILS (MANDATORY)",
    "ACCESS FILTERS",
    "RELATED RECORDS",
    "WORKFLOW HISTORY",
    print,
    notifications,
    "SHOW COMPLETED (DEFAULT)",
    "SHOW LAST (DEFAULT)",
    "SHOW OPEN (DEFAULT)"
) as
    select
        wf_id                        as "WORKFLOW ID",
        wf_lock_proc_rec_on_complete as "LOCK ON COMPLETION",
        wf_link_product              as "INCLUDE PRODUCT",
        wf_link_territory            as "INCLUDE TERRITORY",
        wf_link_study                as "INCLUDE STUDY",
        wf_link_orgentity            as "INCLUDE ORGANIZATIONAL ENTITY",
        wf_link_reportingdestination as "INCLUDE REPORTING DESTINATION",
        wf_link_assignedto           as "INCLUDE ASSIGNED TO",
        wf_link_type                 as "INCLUDE TYPE",
        wf_link_dueby                as "INCLUDE DUE BY",
        wf_org_persons               as persons,
        wf_org_agreement_info        as "AGREEMENT INFORMATION",
        wf_org_reporting_obligations as "REPORTING OBLIGATIONS",
        wf_org_territories           as territories,
        wf_org_products              as products,
        wf_org_roles                 as "STUDIES - ROLES",
        wf_org_organization          as organizations,
        wf_org_benchmarking          as benchmarking,
        wf_sortorder                 as "SORT ORDER (IN MENU)",
        wf_kpi_high                  as "PROCESS KPI HIGH",
        wf_kpi_low                   as "PROCESS KPI LOW",
        wf_enabled                   as "WORKFLOW ENABLED?",
        wf_name                      as "WORKFLOW TITLE",
        wf_title_label               as "RECORD TITLE LABEL",
        wf_owner_id                  as "WORKFLOW OWNER",
        wf_recordprefix              as "RECORD PREFIX (10 CH MAX)",
        (
            select
                process
            from
                view_processes
            where
                process_id = wf_coreprocess
        )                            as "ASSOCIATED CORE PROCESS",
        wf_record_details            as "RECORD INFORMATION",
        wf_basic_information         as "RECORD DETAILS (MANDATORY)",
        wf_access_filters            as "ACCESS FILTERS",
        wf_child_records             as "RELATED RECORDS",
        wf_workflow_actions          as "WORKFLOW HISTORY",
        wf_print                     as print,
        wf_notifications             as notifications,
        wf_show_completed_default,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 116906
                and lv_numval1 = wf_show_last_default
        )                            as wf_show_last_default,
        wf_show_open_default
    from
        gom_wf;


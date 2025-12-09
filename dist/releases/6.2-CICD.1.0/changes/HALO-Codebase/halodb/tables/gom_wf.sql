-- liquibase formatted sql
-- changeset HALODB:1764329674920 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_wf.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_wf.sql:null:5ba15090c39bfabac9cbf08f1ffda6dc8cb48fcc:create

create table halodb.gom_wf (
    wf_id                          number default halo.gom_wf_id_seq.nextval,
    wf_name                        varchar2(255 char),
    wf_owner_id                    number,
    wf_createtime                  timestamp(6),
    wf_lastchanged                 timestamp(6),
    wf_recordprefix                varchar2(10 char),
    wf_coreprocess                 number,
    wf_process_workflow_allocation number,
    wf_kpi_low                     number,
    wf_kpi_high                    number,
    wf_sortorder                   number,
    wf_lock_proc_rec_on_complete   number,
    wf_enabled                     number,
    wf_link_study                  number,
    wf_link_product                number,
    wf_link_orgentity              number,
    wf_link_territory              number,
    wf_link_type                   number,
    wf_link_reportingdestination   number,
    wf_link_dueby                  number,
    wf_link_customercomplaint      number,
    wf_link_medinfo                number,
    wf_childform                   number,
    wf_link_assignedto             number,
    wf_record_details              number,
    wf_basic_information           number,
    wf_workflow_actions            number,
    wf_child_records               number,
    wf_access_filters              number,
    wf_title_label                 varchar2(255 char),
    wf_print                       number,
    wf_notifications               number,
    wf_org_persons                 number,
    wf_org_agreement_info          number,
    wf_org_reporting_obligations   number,
    wf_org_territories             number,
    wf_org_products                number,
    wf_org_roles                   number,
    wf_org_organization            number,
    wf_org_benchmarking            number,
    wf_show_print_help             number,
    wf_show_custom_url_help        varchar2(2000 char),
    wf_icon                        varchar2(255 char),
    wf_default_parent_wf           number,
    wf_default_parent_wf_label     varchar2(255 char),
    wf_default_child_wf            number,
    wf_default_child_wf_label      varchar2(255 char),
    wf_default_details_form        number,
    wf_description                 varchar2(2000 char),
    wf_task_create_role            number,
    wf_upload_to_working_on_init   number,
    wf_cs_threshold_high           number,
    wf_cs_threshold_low            number,
    wf_task_create_options         number(1, 0),
    wf_type                        number,
    wf_correspondence_in           number,
    wf_correspondence_email        varchar2(255 char),
    wf_title_overwrite_tag         varchar2(50 char),
    wf_description_switch          number(1, 0),
    wf_notes_switch                number(1, 0),
    wf_summary_switch              number(1, 0),
    wf_summary_id                  number(20, 0),
    wf_priority_sql                number,
    wf_worklist_id                 number,
    last_modified_date             timestamp(6) default current_timestamp,
    entity_id                      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    nullified_date                 timestamp(6),
    wf_assign_on_create            number(1, 0),
    block_distribution             number default 0 not null enable,
    gom_wf_id                      number default ( halo.seq_gom_wf_pk.nextval ) not null enable,
    wf_show_last_default           number,
    wf_show_open_default           number,
    wf_show_completed_default      number
)
    parallel;

create unique index halodb.gom_wf_pk on
    halodb.gom_wf (
        wf_id,
        entity_id
    );

alter table halodb.gom_wf
    add constraint gom_wf_pk
        primary key ( wf_id,
                      entity_id )
            using index halodb.gom_wf_pk enable;


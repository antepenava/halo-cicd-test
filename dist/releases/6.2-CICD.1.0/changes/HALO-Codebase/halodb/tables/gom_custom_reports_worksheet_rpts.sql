-- liquibase formatted sql
-- changeset HALODB:1764329647010 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_custom_reports_worksheet_rpts.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_custom_reports_worksheet_rpts.sql:null:c173539c3af98bd4f6136c71f7c09ab3a613d369:create

create table halodb.gom_custom_reports_worksheet_rpts (
    id                        number default halo.seq_gom_custom_reports_worksheet_rpts_pk.nextval not null enable,
    worksheet_id              number not null enable,
    flow_id                   number not null enable,
    page_id                   number not null enable,
    session_id                number,
    tenant_id                 varchar2(32 byte),
    base_report_id            number,
    application_user          varchar2(255 byte),
    name                      varchar2(255 byte),
    description               varchar2(4000 byte),
    report_seq                number not null enable,
    report_type               varchar2(8 byte),
    report_alias              varchar2(255 byte),
    status                    varchar2(7 byte),
    view_mode                 varchar2(30 byte),
    category_id               number,
    autosave                  varchar2(1 byte),
    is_default                varchar2(1 byte) not null enable,
    display_rows              number,
    pagination_min_row        number,
    report_columns            varchar2(4000 byte),
    sort_column_1             varchar2(255 byte),
    sort_direction_1          varchar2(255 byte),
    sort_column_2             varchar2(255 byte),
    sort_direction_2          varchar2(255 byte),
    sort_column_3             varchar2(255 byte),
    sort_direction_3          varchar2(255 byte),
    sort_column_4             varchar2(255 byte),
    sort_direction_4          varchar2(255 byte),
    sort_column_5             varchar2(255 byte),
    sort_direction_5          varchar2(255 byte),
    sort_column_6             varchar2(255 byte),
    sort_direction_6          varchar2(255 byte),
    break_on                  varchar2(4000 byte),
    break_enabled_on          varchar2(4000 byte),
    control_break_options     varchar2(255 byte),
    sum_columns_on_break      varchar2(4000 byte),
    avg_columns_on_break      varchar2(4000 byte),
    max_columns_on_break      varchar2(4000 byte),
    min_columns_on_break      varchar2(4000 byte),
    median_columns_on_break   varchar2(4000 byte),
    mode_columns_on_break     varchar2(4000 byte),
    count_columns_on_break    varchar2(4000 byte),
    count_distnt_col_on_break varchar2(4000 byte),
    flashback_mins_ago        varchar2(255 byte),
    flashback_enabled         varchar2(1 byte) not null enable,
    chart_type                varchar2(255 byte),
    chart_3d                  varchar2(1 byte),
    chart_label_column        varchar2(255 byte),
    chart_label_title         varchar2(255 byte),
    chart_value_column        varchar2(255 byte),
    chart_aggregate           varchar2(255 byte),
    chart_value_title         varchar2(255 byte),
    chart_sorting             varchar2(30 byte),
    chart_orientation         varchar2(10 byte),
    calendar_date_column      varchar2(255 byte),
    calendar_display_column   varchar2(255 byte),
    created_on                date default current_timestamp,
    created_by                varchar2(255 byte),
    updated_on                date,
    updated_by                varchar2(255 byte),
    security_group_id         number not null enable,
    entity_id                 number not null enable,
    analysis_id               number not null enable
);

alter table halodb.gom_custom_reports_worksheet_rpts
    add constraint gom_custom_reports_worksheet_rpts_pk
        primary key ( id,
                      analysis_id,
                      entity_id )
            using index enable;

alter table halodb.gom_custom_reports_worksheet_rpts
    add constraint gom_custom_reports_ws_rpt_chart_agg_ck
        check ( chart_aggregate in ( 'SUM', 'AVG', 'MIN', 'MAX', 'COUNT' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_rpts
    add constraint gom_custom_reports_ws_rpt_chrt_ck
        check ( chart_sorting in ( 'DEFAULT', 'VALUE_DESC', 'VALUE_ASC', 'LABEL_DESC', 'LABEL_ASC' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_rpts
    add constraint gom_custom_reports_ws_rpt_chrt_or_ck
        check ( chart_orientation in ( 'vertical', 'horizontal' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_rpts
    add constraint gom_custom_reports_ws_rpt_def_ck
        check ( is_default in ( 'Y', 'N' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_rpts
    add constraint gom_custom_reports_ws_rpt_status_ck
        check ( status in ( 'PRIVATE', 'PUBLIC' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_rpts
    add constraint gom_custom_reports_ws_rpt_type_ck
        check ( report_type in ( 'REPORT', 'CHART', 'GROUP_BY', 'PIVOT' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_rpts
    add constraint gom_custom_reports_ws_rpt_vm_ck
        check ( view_mode in ( 'REPORT', 'ICON', 'DETAIL' ) ) enable;


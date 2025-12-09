-- liquibase formatted sql
-- changeset HALODB:1764329646064 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_custom_reports_worksheet_group_by.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_custom_reports_worksheet_group_by.sql:null:2b54836dbe946298accae1a77d8336ae6fe8dd3f:create

create table halodb.gom_custom_reports_worksheet_group_by (
    id                         number default halo.seq_gom_custom_reports_worksheet_group_by_pk.nextval not null enable,
    flow_id                    number not null enable,
    page_id                    number,
    worksheet_id               number not null enable,
    report_id                  number not null enable,
    group_by_columns           varchar2(4000 byte),
    created_on                 date default current_timestamp,
    created_by                 varchar2(255 byte),
    updated_on                 date,
    updated_by                 varchar2(255 byte),
    security_group_id          number not null enable,
    function_01                varchar2(255 byte),
    function_column_01         varchar2(255 byte),
    function_db_column_name_01 varchar2(128 byte),
    function_label_01          varchar2(4000 byte),
    function_format_mask_01    varchar2(255 byte),
    function_sum_01            varchar2(1 byte),
    function_02                varchar2(255 byte),
    function_column_02         varchar2(255 byte),
    function_db_column_name_02 varchar2(128 byte),
    function_label_02          varchar2(4000 byte),
    function_format_mask_02    varchar2(255 byte),
    function_sum_02            varchar2(1 byte),
    function_03                varchar2(255 byte),
    function_column_03         varchar2(255 byte),
    function_db_column_name_03 varchar2(128 byte),
    function_label_03          varchar2(4000 byte),
    function_format_mask_03    varchar2(255 byte),
    function_sum_03            varchar2(1 byte),
    function_04                varchar2(255 byte),
    function_column_04         varchar2(255 byte),
    function_db_column_name_04 varchar2(128 byte),
    function_label_04          varchar2(4000 byte),
    function_format_mask_04    varchar2(255 byte),
    function_sum_04            varchar2(1 byte),
    function_05                varchar2(255 byte),
    function_column_05         varchar2(255 byte),
    function_db_column_name_05 varchar2(128 byte),
    function_label_05          varchar2(4000 byte),
    function_format_mask_05    varchar2(255 byte),
    function_sum_05            varchar2(1 byte),
    function_06                varchar2(255 byte),
    function_column_06         varchar2(255 byte),
    function_db_column_name_06 varchar2(128 byte),
    function_label_06          varchar2(4000 byte),
    function_format_mask_06    varchar2(255 byte),
    function_sum_06            varchar2(1 byte),
    function_07                varchar2(255 byte),
    function_column_07         varchar2(255 byte),
    function_db_column_name_07 varchar2(128 byte),
    function_label_07          varchar2(4000 byte),
    function_format_mask_07    varchar2(255 byte),
    function_sum_07            varchar2(1 byte),
    function_08                varchar2(255 byte),
    function_column_08         varchar2(255 byte),
    function_db_column_name_08 varchar2(128 byte),
    function_label_08          varchar2(4000 byte),
    function_format_mask_08    varchar2(255 byte),
    function_sum_08            varchar2(1 byte),
    function_09                varchar2(255 byte),
    function_column_09         varchar2(255 byte),
    function_db_column_name_09 varchar2(128 byte),
    function_label_09          varchar2(4000 byte),
    function_format_mask_09    varchar2(255 byte),
    function_sum_09            varchar2(1 byte),
    function_10                varchar2(255 byte),
    function_column_10         varchar2(255 byte),
    function_db_column_name_10 varchar2(128 byte),
    function_label_10          varchar2(4000 byte),
    function_format_mask_10    varchar2(255 byte),
    function_sum_10            varchar2(1 byte),
    function_11                varchar2(255 byte),
    function_column_11         varchar2(255 byte),
    function_db_column_name_11 varchar2(128 byte),
    function_label_11          varchar2(4000 byte),
    function_format_mask_11    varchar2(255 byte),
    function_sum_11            varchar2(1 byte),
    function_12                varchar2(255 byte),
    function_column_12         varchar2(255 byte),
    function_db_column_name_12 varchar2(128 byte),
    function_label_12          varchar2(4000 byte),
    function_format_mask_12    varchar2(255 byte),
    function_sum_12            varchar2(1 byte),
    sort_column_01             varchar2(255 byte),
    sort_direction_01          varchar2(255 byte),
    sort_column_02             varchar2(255 byte),
    sort_direction_02          varchar2(255 byte),
    sort_column_03             varchar2(255 byte),
    sort_direction_03          varchar2(255 byte),
    sort_column_04             varchar2(255 byte),
    sort_direction_04          varchar2(255 byte),
    sort_column_05             varchar2(255 byte),
    sort_direction_05          varchar2(255 byte),
    sort_column_06             varchar2(255 byte),
    sort_direction_06          varchar2(255 byte),
    sort_column_07             varchar2(255 byte),
    sort_direction_07          varchar2(255 byte),
    sort_column_08             varchar2(255 byte),
    sort_direction_08          varchar2(255 byte),
    sort_column_09             varchar2(255 byte),
    sort_direction_09          varchar2(255 byte),
    sort_column_10             varchar2(255 byte),
    sort_direction_10          varchar2(255 byte),
    sort_column_11             varchar2(255 byte),
    sort_direction_11          varchar2(255 byte),
    sort_column_12             varchar2(255 byte),
    sort_direction_12          varchar2(255 byte),
    entity_id                  number not null enable,
    analysis_id                number not null enable
);

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_groupby_pk
        primary key ( id,
                      analysis_id,
                      entity_id )
            using index enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_funtn10_ck
        check ( function_10 in ( 'SUM', 'AVG', 'MAX', 'MIN', 'MEDIAN',
                                 'COUNT', 'COUNT_DISTINCT', 'RATIO_TO_REPORT_SUM', 'RATIO_TO_REPORT_COUNT' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_funtn11_ck
        check ( function_11 in ( 'SUM', 'AVG', 'MAX', 'MIN', 'MEDIAN',
                                 'COUNT', 'COUNT_DISTINCT', 'RATIO_TO_REPORT_SUM', 'RATIO_TO_REPORT_COUNT' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_funtn12_ck
        check ( function_12 in ( 'SUM', 'AVG', 'MAX', 'MIN', 'MEDIAN',
                                 'COUNT', 'COUNT_DISTINCT', 'RATIO_TO_REPORT_SUM', 'RATIO_TO_REPORT_COUNT' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_funtn1_ck
        check ( function_01 in ( 'SUM', 'AVG', 'MAX', 'MIN', 'MEDIAN',
                                 'COUNT', 'COUNT_DISTINCT', 'RATIO_TO_REPORT_SUM', 'RATIO_TO_REPORT_COUNT' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_funtn2_ck
        check ( function_02 in ( 'SUM', 'AVG', 'MAX', 'MIN', 'MEDIAN',
                                 'COUNT', 'COUNT_DISTINCT', 'RATIO_TO_REPORT_SUM', 'RATIO_TO_REPORT_COUNT' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_funtn3_ck
        check ( function_03 in ( 'SUM', 'AVG', 'MAX', 'MIN', 'MEDIAN',
                                 'COUNT', 'COUNT_DISTINCT', 'RATIO_TO_REPORT_SUM', 'RATIO_TO_REPORT_COUNT' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_funtn4_ck
        check ( function_04 in ( 'SUM', 'AVG', 'MAX', 'MIN', 'MEDIAN',
                                 'COUNT', 'COUNT_DISTINCT', 'RATIO_TO_REPORT_SUM', 'RATIO_TO_REPORT_COUNT' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_funtn5_ck
        check ( function_05 in ( 'SUM', 'AVG', 'MAX', 'MIN', 'MEDIAN',
                                 'COUNT', 'COUNT_DISTINCT', 'RATIO_TO_REPORT_SUM', 'RATIO_TO_REPORT_COUNT' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_funtn6_ck
        check ( function_06 in ( 'SUM', 'AVG', 'MAX', 'MIN', 'MEDIAN',
                                 'COUNT', 'COUNT_DISTINCT', 'RATIO_TO_REPORT_SUM', 'RATIO_TO_REPORT_COUNT' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_funtn7_ck
        check ( function_07 in ( 'SUM', 'AVG', 'MAX', 'MIN', 'MEDIAN',
                                 'COUNT', 'COUNT_DISTINCT', 'RATIO_TO_REPORT_SUM', 'RATIO_TO_REPORT_COUNT' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_funtn8_ck
        check ( function_08 in ( 'SUM', 'AVG', 'MAX', 'MIN', 'MEDIAN',
                                 'COUNT', 'COUNT_DISTINCT', 'RATIO_TO_REPORT_SUM', 'RATIO_TO_REPORT_COUNT' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_funtn9_ck
        check ( function_09 in ( 'SUM', 'AVG', 'MAX', 'MIN', 'MEDIAN',
                                 'COUNT', 'COUNT_DISTINCT', 'RATIO_TO_REPORT_SUM', 'RATIO_TO_REPORT_COUNT' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_sortdir10_ck
        check ( sort_direction_10 in ( 'ASC', 'ASC NULLS LAST', 'ASC NULLS FIRST', 'DESC', 'DESC NULLS LAST',
                                       'DESC NULLS FIRST' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_sortdir11_ck
        check ( sort_direction_11 in ( 'ASC', 'ASC NULLS LAST', 'ASC NULLS FIRST', 'DESC', 'DESC NULLS LAST',
                                       'DESC NULLS FIRST' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_sortdir12_ck
        check ( sort_direction_12 in ( 'ASC', 'ASC NULLS LAST', 'ASC NULLS FIRST', 'DESC', 'DESC NULLS LAST',
                                       'DESC NULLS FIRST' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_sortdir1_ck
        check ( sort_direction_01 in ( 'ASC', 'ASC NULLS LAST', 'ASC NULLS FIRST', 'DESC', 'DESC NULLS LAST',
                                       'DESC NULLS FIRST' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_sortdir2_ck
        check ( sort_direction_02 in ( 'ASC', 'ASC NULLS LAST', 'ASC NULLS FIRST', 'DESC', 'DESC NULLS LAST',
                                       'DESC NULLS FIRST' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_sortdir3_ck
        check ( sort_direction_03 in ( 'ASC', 'ASC NULLS LAST', 'ASC NULLS FIRST', 'DESC', 'DESC NULLS LAST',
                                       'DESC NULLS FIRST' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_sortdir4_ck
        check ( sort_direction_04 in ( 'ASC', 'ASC NULLS LAST', 'ASC NULLS FIRST', 'DESC', 'DESC NULLS LAST',
                                       'DESC NULLS FIRST' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_sortdir5_ck
        check ( sort_direction_05 in ( 'ASC', 'ASC NULLS LAST', 'ASC NULLS FIRST', 'DESC', 'DESC NULLS LAST',
                                       'DESC NULLS FIRST' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_sortdir6_ck
        check ( sort_direction_06 in ( 'ASC', 'ASC NULLS LAST', 'ASC NULLS FIRST', 'DESC', 'DESC NULLS LAST',
                                       'DESC NULLS FIRST' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_sortdir7_ck
        check ( sort_direction_07 in ( 'ASC', 'ASC NULLS LAST', 'ASC NULLS FIRST', 'DESC', 'DESC NULLS LAST',
                                       'DESC NULLS FIRST' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_sortdir8_ck
        check ( sort_direction_08 in ( 'ASC', 'ASC NULLS LAST', 'ASC NULLS FIRST', 'DESC', 'DESC NULLS LAST',
                                       'DESC NULLS FIRST' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_grpby_sortdir9_ck
        check ( sort_direction_09 in ( 'ASC', 'ASC NULLS LAST', 'ASC NULLS FIRST', 'DESC', 'DESC NULLS LAST',
                                       'DESC NULLS FIRST' ) ) enable;


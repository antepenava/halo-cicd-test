-- liquibase formatted sql
-- changeset HALODB:1764329646678 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_custom_reports_worksheet_pivot_agg.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_custom_reports_worksheet_pivot_agg.sql:null:a14e97c4c87b6d71384b1e4104a30fd1932de1e3:create

create table halodb.gom_custom_reports_worksheet_pivot_agg (
    id                number default halo.seq_gom_custom_reports_worksheet_pivot_agg_pk.nextval not null enable,
    pivot_id          number not null enable,
    display_seq       number not null enable,
    function_name     varchar2(255 byte) not null enable,
    column_name       varchar2(255 byte) not null enable,
    db_column_name    varchar2(128 byte) not null enable,
    column_label      varchar2(4000 byte),
    format_mask       varchar2(255 byte),
    display_sum       varchar2(1 byte),
    created_on        date default current_timestamp,
    created_by        varchar2(255 byte),
    updated_on        date,
    updated_by        varchar2(255 byte),
    security_group_id number not null enable,
    entity_id         number not null enable,
    analysis_id       number not null enable
);

alter table halodb.gom_custom_reports_worksheet_pivot_agg
    add constraint gom_custom_reports_ws_pivot_agg_funtn_ck
        check ( function_name in ( 'SUM', 'AVG', 'MAX', 'MIN', 'MEDIAN',
                                   'COUNT', 'COUNT_DISTINCT', 'RATIO_TO_REPORT_SUM', 'RATIO_TO_REPORT_COUNT' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_pivot_agg
    add constraint gom_custom_reports_ws_pivot_agg_pk
        primary key ( id,
                      analysis_id,
                      entity_id )
            using index enable;

alter table halodb.gom_custom_reports_worksheet_pivot_agg
    add constraint gom_custom_reports_ws_pivot_agg_sum_ck
        check ( display_sum in ( 'Y', 'N' ) ) enable;


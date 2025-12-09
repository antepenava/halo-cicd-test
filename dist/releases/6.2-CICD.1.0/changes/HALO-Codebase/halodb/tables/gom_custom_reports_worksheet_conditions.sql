-- liquibase formatted sql
-- changeset HALODB:1764329645821 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_custom_reports_worksheet_conditions.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_custom_reports_worksheet_conditions.sql:null:84aee040012db2951d3dc733f7b771a46f4a1c5f:create

create table halodb.gom_custom_reports_worksheet_conditions (
    id                 number default halo.seq_gom_custom_reports_worksheet_conditions_pk.nextval not null enable,
    flow_id            number not null enable,
    page_id            number,
    worksheet_id       number not null enable,
    report_id          number not null enable,
    name               varchar2(255 byte),
    condition_type     varchar2(255 byte),
    allow_delete       varchar2(1 byte) not null enable,
    column_name        varchar2(4000 byte),
    operator           varchar2(30 byte),
    expr_type          varchar2(255 byte),
    expr               varchar2(4000 byte),
    expr2              varchar2(4000 byte),
    time_zone          varchar2(100 byte),
    condition_sql      varchar2(4000 byte),
    condition_display  varchar2(4000 byte),
    enabled            varchar2(1 byte) not null enable,
    highlight_sequence number,
    row_bg_color       varchar2(255 byte),
    row_font_color     varchar2(255 byte),
    row_format         varchar2(3 byte),
    column_bg_color    varchar2(255 byte),
    column_font_color  varchar2(255 byte),
    column_format      varchar2(3 byte),
    created_on         date default current_timestamp,
    created_by         varchar2(255 byte),
    updated_on         date,
    updated_by         varchar2(255 byte),
    security_group_id  number not null enable,
    entity_id          number not null enable,
    analysis_id        number not null enable
);

alter table halodb.gom_custom_reports_worksheet_conditions
    add constraint gom_custom_reports_worksheet_cond_pk
        primary key ( id,
                      analysis_id,
                      entity_id )
            using index enable;

alter table halodb.gom_custom_reports_worksheet_conditions
    add constraint gom_custom_reports_ws_c_del_ck
        check ( allow_delete in ( 'Y', 'N', 'R' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_conditions
    add constraint gom_custom_reports_ws_c_type_ck
        check ( condition_type in ( 'FILTER', 'HIGHLIGHT', 'SEARCH' ) ) enable;


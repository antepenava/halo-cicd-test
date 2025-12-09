-- liquibase formatted sql
-- changeset HALODB:1764329645682 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_custom_reports_worksheet_computation.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_custom_reports_worksheet_computation.sql:null:4868b5876f71f3def290782d0deb5856bb7ca59d:create

create table halodb.gom_custom_reports_worksheet_computation (
    id                number default halo.seq_gom_custom_reports_worksheet_computation_pk.nextval not null enable,
    flow_id           number not null enable,
    page_id           number,
    worksheet_id      number not null enable,
    report_id         number not null enable,
    db_column_name    varchar2(128 byte) not null enable,
    column_identifier varchar2(10 byte) not null enable,
    computation_expr  varchar2(4000 byte),
    format_mask       varchar2(255 byte),
    column_type       varchar2(255 byte),
    column_label      varchar2(4000 byte) not null enable,
    report_label      varchar2(4000 byte) not null enable,
    created_on        date default current_timestamp,
    created_by        varchar2(255 byte),
    updated_on        date,
    updated_by        varchar2(255 byte),
    security_group_id number not null enable,
    entity_id         number not null enable,
    analysis_id       number not null enable
);

alter table halodb.gom_custom_reports_worksheet_computation
    add constraint gom_custom_reports_valid_ws_comp_type
        check ( column_type in ( 'STRING', 'DATE', 'NUMBER', 'CLOB', 'OTHER' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_computation
    add constraint gom_custom_reports_ws_comp_cols_pk
        primary key ( id,
                      analysis_id,
                      entity_id )
            using index enable;


-- liquibase formatted sql
-- changeset HALODB:1764329646581 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_custom_reports_worksheet_pivot.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_custom_reports_worksheet_pivot.sql:null:537c263df4cb9e0f7910bf8d775319301d9f0b3b:create

create table halodb.gom_custom_reports_worksheet_pivot (
    id                number default halo.seq_gom_custom_reports_worksheet_pivot_pk.nextval not null enable,
    flow_id           number not null enable,
    page_id           number,
    worksheet_id      number not null enable,
    report_id         number not null enable,
    pivot_columns     varchar2(4000 byte) not null enable,
    row_columns       varchar2(4000 byte) not null enable,
    created_on        date default current_timestamp,
    created_by        varchar2(255 byte),
    updated_on        date,
    updated_by        varchar2(255 byte),
    security_group_id number not null enable,
    entity_id         number not null enable,
    analysis_id       number not null enable
);

alter table halodb.gom_custom_reports_worksheet_pivot
    add constraint gom_custom_reports_ws_pivot_pk
        primary key ( id,
                      analysis_id,
                      entity_id )
            using index enable;


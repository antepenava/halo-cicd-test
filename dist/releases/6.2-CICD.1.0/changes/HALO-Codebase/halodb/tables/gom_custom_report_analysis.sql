-- liquibase formatted sql
-- changeset HALODB:1764329645592 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_custom_report_analysis.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_custom_report_analysis.sql:null:4024156a0fc58625f6e3fbb438994ff2d5c5a41b:create

create table halodb.gom_custom_report_analysis (
    id                 number not null enable,
    name               varchar2(100 byte) not null enable,
    description        varchar2(4000 byte),
    created_date       timestamp(6) default current_timestamp not null enable,
    created_by         varchar2(100 byte) not null enable,
    last_modified_date timestamp(6) not null enable,
    last_modified_by   varchar2(100 byte) not null enable,
    entity_id          number not null enable,
    flow_id            number not null enable,
    page_id            number not null enable,
    application_user   varchar2(100 byte) not null enable,
    master_id          number not null enable,
    revision           number not null enable,
    is_default         number default 0 not null enable,
    frequency_id       number default null
);

alter table halodb.gom_custom_report_analysis
    add constraint gom_custom_report_analysis_pk primary key ( id,
                                                               entity_id )
        using index enable;


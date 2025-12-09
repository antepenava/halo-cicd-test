-- liquibase formatted sql
-- changeset HALODB:1764329646824 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_custom_reports_worksheet_pivot_sort.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_custom_reports_worksheet_pivot_sort.sql:null:323e80da51aa4e9df13db06b3bc120ec3be6e7df:create

create table halodb.gom_custom_reports_worksheet_pivot_sort (
    id                number default halo.seq_gom_custom_reports_worksheet_pivot_sort_pk.nextval not null enable,
    pivot_id          number not null enable,
    sort_seq          number not null enable,
    sort_column_name  varchar2(255 byte) not null enable,
    sort_direction    varchar2(255 byte) not null enable,
    created_on        date default current_timestamp,
    created_by        varchar2(255 byte),
    updated_on        date,
    updated_by        varchar2(255 byte),
    security_group_id number not null enable,
    entity_id         number not null enable,
    analysis_id       number not null enable
);

alter table halodb.gom_custom_reports_worksheet_pivot_sort
    add constraint gom_custom_reports_ws_pivot_sortdir_ck
        check ( sort_direction in ( 'ASC', 'ASC NULLS LAST', 'ASC NULLS FIRST', 'DESC', 'DESC NULLS LAST',
                                    'DESC NULLS FIRST' ) ) enable;

alter table halodb.gom_custom_reports_worksheet_pivot_sort
    add constraint gom_custom_reports_ws_pivot_sort_pk
        primary key ( id,
                      analysis_id,
                      entity_id )
            using index enable;


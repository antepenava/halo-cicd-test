-- liquibase formatted sql
-- changeset HALODB:1764329666563 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_child_list.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_child_list.sql:null:715cb7ba86bd82eba6da634e1c96e084d3d1867f:create

create table halodb.gom_process_child_list (
    child_list_id      number default halo.seq_gom_process_child_list_pk.nextval not null enable,
    master_id          number not null enable,
    master_revision    number not null enable,
    page_id            varchar2(10 char),
    child_num_1        number,
    child_num_2        number,
    child_char255_1    varchar2(255 char),
    child_char255_2    varchar2(255 char),
    child_char255_3    varchar2(255 char),
    child_char255_4    varchar2(255 char),
    child_char4000_1   varchar2(4000 char),
    child_char4000_2   varchar2(4000 char),
    child_date_1       date,
    child_date_2       date,
    child_timestamp_1  timestamp(6),
    child_timestamp_2  timestamp(6),
    last_modified_date timestamp(6),
    entity_id          number default nvl(
        sys_context('HALODB_ctx', 'HALODB_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.gom_master_child_list_pk on
    halodb.gom_process_child_list (
        child_list_id
    );

alter table halodb.gom_process_child_list
    add constraint gom_master_child_list_pk
        primary key ( child_list_id )
            using index halodb.gom_master_child_list_pk enable;


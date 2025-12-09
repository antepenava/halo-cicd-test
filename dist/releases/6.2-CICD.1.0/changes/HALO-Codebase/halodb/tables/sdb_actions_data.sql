-- liquibase formatted sql
-- changeset HALODB:1764329716335 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\sdb_actions_data.sql
-- sqlcl_snapshot src/database/halodb/tables/sdb_actions_data.sql:null:54cc115afeb4923d3763c71d52a75c38808bbdfd:create

create table halodb.sdb_actions_data (
    id                      number default halo.sdb_actions_data_seq.nextval,
    sdbnumber               varchar2(30 char),
    processed               timestamp(6),
    process_record_id       number,
    sender_local_code       number,
    date_open               varchar2(10 char),
    date_due                varchar2(10 char),
    date_done               varchar2(10 char),
    description             varchar2(4000 char),
    action_status           varchar2(30 char),
    deleted                 varchar2(10 char),
    action_type             varchar2(255 char),
    process_record_revision number default 1,
    seq_num                 number,
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.sdb_actions_data_pk on
    halodb.sdb_actions_data (
        id
    );

alter table halodb.sdb_actions_data
    add constraint sdb_actions_data_id_nn check ( id is not null ) enable;

alter table halodb.sdb_actions_data
    add constraint sdb_actions_data_pk
        primary key ( id )
            using index halodb.sdb_actions_data_pk enable;


-- liquibase formatted sql
-- changeset HALODB:1764329716500 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\sdb_icsr_data.sql
-- sqlcl_snapshot src/database/halodb/tables/sdb_icsr_data.sql:null:d8fb50acd78edc87776dbf4e945b3a0dce4d663e:create

create table halodb.sdb_icsr_data (
    sdbstate                varchar2(255 char),
    sdbcasenum              varchar2(255 char),
    processed               timestamp(6),
    id                      number default halo.sdb_icsr_data_seq.nextval,
    process_record_id       number,
    process_record_revision number default 1,
    sdbreporttype           varchar2(255 char),
    safetydate              varchar2(10 char),
    country                 varchar2(255 char),
    study                   varchar2(255 char),
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.sdb_icsr_data_pk on
    halodb.sdb_icsr_data (
        id
    );

alter table halodb.sdb_icsr_data
    add constraint sdb_icsr_data_id_nn check ( id is not null ) enable;

alter table halodb.sdb_icsr_data
    add constraint sdb_icsr_data_pk
        primary key ( id )
            using index halodb.sdb_icsr_data_pk enable;


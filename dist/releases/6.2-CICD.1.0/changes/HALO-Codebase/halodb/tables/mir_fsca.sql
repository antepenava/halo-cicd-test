-- liquibase formatted sql
-- changeset HALODB:1764329699585 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_fsca.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_fsca.sql:null:5fb8956be72f920d27ae271a6ed4ed4a1e850f25:create

create table halodb.mir_fsca (
    mir_fsca_id          number default halo.seq_mir_fsca_pk.nextval not null enable,
    att_fsn_english_flag number,
    att_fsn_nat_flag     number,
    att_fsn_other_flag   number,
    att_fsn_other_text   varchar2(4000 char),
    att_status           varchar2(5 char),
    description          clob,
    progress             clob,
    background           clob,
    master_id            number not null enable,
    revision             number not null enable,
    created_date         timestamp(6) default current_timestamp not null enable,
    advice               clob,
    time_schedule        clob,
    comments             clob,
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_fsca_desc on
    halodb.mir_fsca (
        mir_fsca_id
    );

alter table halodb.mir_fsca
    add constraint pk_mir_fsca_desc
        primary key ( mir_fsca_id )
            using index halodb.pk_mir_fsca_desc enable;


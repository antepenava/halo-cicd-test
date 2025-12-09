-- liquibase formatted sql
-- changeset HALODB:1764329672040 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_study.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_study.sql:null:53b4f31e2f3252de5e4f166f551cbf767a04d7a9:create

create table halodb.gom_study (
    gom_study_id       number default halo.seq_gom_study_pk.nextval not null enable,
    master_id          number not null enable,
    revision           number not null enable,
    status             varchar2(2000 char),
    phase              varchar2(2000 char),
    start_date         date,
    end_planned_date   date,
    end_date           date,
    sponsor_name       varchar2(2000 char),
    territory_notes    varchar2(2000 char),
    objectives         varchar2(2000 char),
    keywords           varchar2(2000 char),
    focus              varchar2(2000 char),
    enrolment          varchar2(2000 char),
    protocol_num       varchar2(2000 char),
    protocol_title     varchar2(2000 char),
    project_id         varchar2(2000 char),
    trial_identifier   varchar2(2000 char),
    api                varchar2(2000 char),
    api_notes          varchar2(2000 char),
    drug_identifier    varchar2(2000 char),
    pass               varchar2(2000 char),
    pass_eu            varchar2(2000 char),
    paes               varchar2(2000 char),
    blinding_type      number,
    blinding_status    number,
    study_type_id      varchar2(2000 char),
    other_study_type   number,
    last_modified_date timestamp(6),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_gom_study_pk on
    halodb.gom_study (
        gom_study_id
    );

alter table halodb.gom_study
    add constraint pk_gom_study
        primary key ( gom_study_id )
            using index halodb.idx_gom_study_pk enable;


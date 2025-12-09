-- liquibase formatted sql
-- changeset HALODB:1764329714845 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\psr_approval.sql
-- sqlcl_snapshot src/database/halodb/tables/psr_approval.sql:null:a4cb0e14436838c5dc8d7f7abdb0bc96d8c26b60:create

create table halodb.psr_approval (
    psr_approval_id         number default halo.seq_psr_approval_pk.nextval not null enable,
    master_id               number not null enable,
    revision                number not null enable,
    psr_identifier          varchar2(50 char),
    approval_status         number,
    approval_start_date     date,
    approval_end_date       date,
    gmdn_code               number,
    created_date            timestamp(6) default current_timestamp,
    model_num               varchar2(300 char),
    report_date             date,
    api_response            clob,
    last_modified_date      timestamp(6) default current_timestamp not null enable,
    mir_reporter_details_id number,
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_psr_approval on
    halodb.psr_approval (
        psr_approval_id
    );

alter table halodb.psr_approval
    add constraint pk_mir_psr_approval
        primary key ( psr_approval_id )
            using index halodb.pk_mir_psr_approval enable;


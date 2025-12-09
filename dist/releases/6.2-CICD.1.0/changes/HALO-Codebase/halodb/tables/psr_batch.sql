-- liquibase formatted sql
-- changeset HALODB:1764329715107 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\psr_batch.sql
-- sqlcl_snapshot src/database/halodb/tables/psr_batch.sql:null:1667c8369dc5a052577fe43fa068e87062ca0f04:create

create table halodb.psr_batch (
    psr_batch_id            number default halo.seq_psr_batch_pk.nextval not null enable,
    psr_approval_id         number,
    master_id               number not null enable,
    revision                number not null enable,
    psr_identifier          varchar2(50 char),
    created_date            timestamp(6) default current_timestamp,
    submission_date         date,
    ae_from_date            date,
    ae_to_date              date,
    contact_first_name      varchar2(255 char),
    contact_last_name       varchar2(255 char),
    contact_email           varchar2(500 char),
    gmdn_code               number,
    model_num               varchar2(300 char),
    manufacturer            varchar2(255 char),
    api_response            clob,
    last_modified_date      timestamp(6) default current_timestamp not null enable,
    mir_reporter_details_id number,
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_psr_batch on
    halodb.psr_batch (
        psr_batch_id
    );

alter table halodb.psr_batch
    add constraint pk_psr_batch
        primary key ( psr_batch_id )
            using index halodb.pk_psr_batch enable;


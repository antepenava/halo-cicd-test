-- liquibase formatted sql
-- changeset HALODB:1764329703380 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_sae.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_sae.sql:null:6ebee86fe946201311a01d702320380ac0a3dd84:create

create table halodb.mir_sae (
    mir_sae_id                   number default halo.seq_mir_sae_pk.nextval not null enable,
    master_id                    number not null enable,
    revision                     number not null enable,
    status                       varchar2(10 char),
    subject_id                   varchar2(100 char),
    country_code                 varchar2(60 char),
    sae_dd                       varchar2(50 char),
    event_classification         varchar2(100 char),
    procedure_sponsor_assessment varchar2(4000 char),
    procedure_inv_assessment     varchar2(4000 char),
    device_sponsor_assessment    varchar2(4000 char),
    device_inv_assessment        varchar2(4000 char),
    unanticipated_sade           varchar2(50 char),
    investigation_arm            varchar2(50 char),
    event_status                 varchar2(50 char),
    event_resolution_date        date,
    sae_id_code                  varchar2(100 char),
    patient_onset_age            number,
    sae_batch_id                 number,
    last_modified_date           timestamp(6) default current_timestamp not null enable,
    device_deficiency            number(1, 0),
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_sae on
    halodb.mir_sae (
        mir_sae_id
    );

alter table halodb.mir_sae
    add constraint pk_mir_sae
        primary key ( mir_sae_id )
            using index halodb.pk_mir_sae enable;


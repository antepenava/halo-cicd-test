-- liquibase formatted sql
-- changeset HALODB:1764329699790 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_incident.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_incident.sql:null:36a52c9a11de720714ee978c44f6daff48c6b730:create

create table halodb.mir_incident (
    mir_incident_id               number default halo.seq_mir_incident_pk.nextval not null enable,
    mir_admin_info_id             number,
    mir_device_info_id            number,
    mir_mfr_investigation_id      number,
    mir_patient_info_id           number,
    mir_clinical_event_info_id    number,
    mir_initial_reporter_info_id  number,
    mir_fsca_id                   number,
    mir_trend_id                  number,
    master_id                     number not null enable,
    revision                      number not null enable,
    version                       varchar2(50 char),
    creation_date                 varchar2(30 char),
    form_language                 varchar2(5 char),
    additional_comments_narrative clob,
    created_date                  timestamp(6) default current_timestamp,
    mir_psr_id                    number,
    last_modified_date            timestamp(6) default current_timestamp not null enable,
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_incident on
    halodb.mir_incident (
        mir_incident_id
    );

alter table halodb.mir_incident
    add constraint pk_mir_incident
        primary key ( mir_incident_id )
            using index halodb.pk_mir_incident enable;


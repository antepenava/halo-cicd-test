-- liquibase formatted sql
-- changeset HALODB:1764329696058 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_clinical_event_info_code_choice.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_clinical_event_info_code_choice.sql:null:899f8cedd085bacca2cf97fdb3fbb178c1ea7a30:create

create table halodb.mir_clinical_event_info_code_choice (
    mir_clinical_event_info_code_choice_id number default halo.seq_mir_clinical_event_info_code_choice_pk.nextval not null enable,
    mir_clinical_event_info_id             number not null enable,
    imdrf_code_choice_value                varchar2(10 char),
    seq_significance                       number,
    last_modified_date                     timestamp(6) default current_timestamp not null enable,
    entity_id                              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_clinical_event_info_code_choice on
    halodb.mir_clinical_event_info_code_choice (
        mir_clinical_event_info_code_choice_id
    );

alter table halodb.mir_clinical_event_info_code_choice
    add constraint pk_mir_clinical_event_info_code_choice
        primary key ( mir_clinical_event_info_code_choice_id )
            using index halodb.pk_mir_clinical_event_info_code_choice enable;


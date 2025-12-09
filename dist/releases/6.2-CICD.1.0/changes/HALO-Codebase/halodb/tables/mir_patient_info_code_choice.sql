-- liquibase formatted sql
-- changeset HALODB:1764329701861 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_patient_info_code_choice.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_patient_info_code_choice.sql:null:cb07384d5973571edbe3b7e83e749a0c2a8b4266:create

create table halodb.mir_patient_info_code_choice (
    mir_patient_info_code_choice_id number default halo.seq_mir_patient_info_code_choice_pk.nextval not null enable,
    mir_patient_info_id             number not null enable,
    mir_patient_info_choice_value   varchar2(8 char),
    mir_patient_info_choice_type_id number,
    seq_significance                number,
    last_modified_date              timestamp(6) default current_timestamp not null enable,
    entity_id                       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_patient_info_code_choice on
    halodb.mir_patient_info_code_choice (
        mir_patient_info_code_choice_id
    );

alter table halodb.mir_patient_info_code_choice
    add constraint pk_mir_patient_info_code_choice
        primary key ( mir_patient_info_code_choice_id )
            using index halodb.pk_mir_patient_info_code_choice enable;


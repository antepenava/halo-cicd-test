-- liquibase formatted sql
-- changeset HALODB:1764329697806 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_device_class_ivdr.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_device_class_ivdr.sql:null:bb74791571f5422261bfeabd8693129dc466d621:create

create table halodb.mir_device_class_ivdr (
    mir_device_class_ivdr_id   number default halo.seq_mir_device_class_ivdr_pk.nextval not null enable,
    self_testing_flag          number,
    near_patient_testing_flag  number,
    professional_testing_flag  number,
    companion_diagnostics_flag number,
    reagent_flag               number,
    software_flag              number,
    instrument_flag            number,
    sterile_conditions_flag    number,
    master_id                  number not null enable,
    revision                   number not null enable,
    created_date               timestamp(6) default current_timestamp not null enable,
    last_modified_date         timestamp(6) default current_timestamp not null enable,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_device_class_ivdr on
    halodb.mir_device_class_ivdr (
        mir_device_class_ivdr_id
    );

alter table halodb.mir_device_class_ivdr
    add constraint pk_mir_device_class_ivdr
        primary key ( mir_device_class_ivdr_id )
            using index halodb.pk_mir_device_class_ivdr enable;


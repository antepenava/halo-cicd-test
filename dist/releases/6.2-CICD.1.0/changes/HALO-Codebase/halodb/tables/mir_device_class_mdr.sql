-- liquibase formatted sql
-- changeset HALODB:1764329698048 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_device_class_mdr.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_device_class_mdr.sql:null:a8b1e25e5e59dcfe7fc8ad84a274741b977e883c:create

create table halodb.mir_device_class_mdr (
    mir_device_class_mdr_id number default halo.seq_mir_device_class_mdr_pk.nextval not null enable,
    implantable_flag        number,
    active_device_flag      number,
    intended_to_admin_flag  number,
    sterile_conditions_flag number,
    measuring_function_flag number,
    reusable_flag           number,
    software_flag           number,
    systems_flag            number,
    procedure_packs_flag    number,
    custom_made_flag        number,
    non_medical_flag        number,
    master_id               number not null enable,
    revision                number not null enable,
    created_date            timestamp(6) default current_timestamp not null enable,
    last_modified_date      timestamp(6) default current_timestamp not null enable,
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_device_class_mdr on
    halodb.mir_device_class_mdr (
        mir_device_class_mdr_id
    );

alter table halodb.mir_device_class_mdr
    add constraint pk_mir_device_class_mdr
        primary key ( mir_device_class_mdr_id )
            using index halodb.pk_mir_device_class_mdr enable;


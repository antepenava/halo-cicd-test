-- liquibase formatted sql
-- changeset HALODB:1764329638549 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\adr_safety_report_field.sql
-- sqlcl_snapshot src/database/halodb/tables/adr_safety_report_field.sql:null:1e9947b0a05d902880c34ea1e35f37b5411ae57f:create

create table halodb.adr_safety_report_field (
    adr_safety_report_field_id number default halo.seq_adr_safety_report_field_pk.nextval not null enable,
    adr_safety_report_id       number,
    field_name                 varchar2(100 char),
    field_value                varchar2(100 char),
    master_id                  number,
    revision                   number,
    last_modified_date         timestamp(6) not null enable,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_adr_safety_report_field on
    halodb.adr_safety_report_field (
        adr_safety_report_field_id
    );

alter table halodb.adr_safety_report_field
    add constraint cns_adr_safety_report_field_master_id_nn check ( master_id is not null ) enable;

alter table halodb.adr_safety_report_field
    add constraint cns_adr_safety_report_field_revision_nn check ( revision is not null ) enable;

alter table halodb.adr_safety_report_field
    add constraint pk_adr_safety_report_field
        primary key ( adr_safety_report_field_id )
            using index halodb.pk_adr_safety_report_field enable;


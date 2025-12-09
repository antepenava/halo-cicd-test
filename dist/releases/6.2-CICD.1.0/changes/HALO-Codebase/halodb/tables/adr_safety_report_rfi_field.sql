-- liquibase formatted sql
-- changeset HALODB:1764329639097 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\adr_safety_report_rfi_field.sql
-- sqlcl_snapshot src/database/halodb/tables/adr_safety_report_rfi_field.sql:null:c299d3d661c16dd7da00e2957b4bdd90ff495a9c:create

create table halodb.adr_safety_report_rfi_field (
    adr_safety_report_rfi_field_id number not null enable,
    adr_safety_report_rfi_id       number not null enable,
    field_name                     varchar2(2000 char) not null enable,
    field_value                    varchar2(2000 char),
    last_modified_date             timestamp(6) default current_timestamp not null enable,
    entity_id                      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.pk_adr_safety_report_rfi_field on
    halodb.adr_safety_report_rfi_field (
        adr_safety_report_rfi_field_id
    );

alter table halodb.adr_safety_report_rfi_field
    add constraint ak_adr_safety_report__adr_safe unique ( adr_safety_report_rfi_id,
                                                           field_name )
        using index enable;

alter table halodb.adr_safety_report_rfi_field
    add constraint pk_adr_safety_report_rfi_field
        primary key ( adr_safety_report_rfi_field_id )
            using index halodb.pk_adr_safety_report_rfi_field enable;


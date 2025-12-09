-- liquibase formatted sql
-- changeset HALODB:1764329638835 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\adr_safety_report_rfi.sql
-- sqlcl_snapshot src/database/halodb/tables/adr_safety_report_rfi.sql:null:92849c2729ae0301b1f64e20f02f4f9fd180a44d:create

create table halodb.adr_safety_report_rfi (
    adr_safety_report_rfi_id number default halo.seq_adr_safety_report_rfi_pk.nextval not null enable,
    adr_safety_report_id     number not null enable,
    master_id                number,
    revision                 number,
    template_id              number,
    rfi_letter_narrative     clob,
    rfi_type_id              number,
    last_modified_date       timestamp(6) default current_timestamp not null enable,
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.pk_adr_safety_report_rfi on
    halodb.adr_safety_report_rfi (
        adr_safety_report_rfi_id
    );

alter table halodb.adr_safety_report_rfi
    add constraint cns_adr_safety_report_rfi_master_id_nn check ( master_id is not null ) enable;

alter table halodb.adr_safety_report_rfi
    add constraint cns_adr_safety_report_rfi_revision_nn check ( revision is not null ) enable;

alter table halodb.adr_safety_report_rfi
    add constraint pk_adr_safety_report_rfi
        primary key ( adr_safety_report_rfi_id )
            using index halodb.pk_adr_safety_report_rfi enable;


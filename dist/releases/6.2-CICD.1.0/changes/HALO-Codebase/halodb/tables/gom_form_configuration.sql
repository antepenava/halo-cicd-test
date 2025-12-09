-- liquibase formatted sql
-- changeset HALODB:1764329661361 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_form_configuration.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_form_configuration.sql:null:ee123758cc556e49ec3a74c271cdb19b8a49039f:create

create table halodb.gom_form_configuration (
    id                 number default halo.seq_gom_form_configuration_pk.nextval not null enable,
    form_id            number,
    label              varchar2(100 byte),
    ich_field          varchar2(255 byte),
    parent_ich_field   varchar2(255 byte),
    dataelement        varchar2(255 byte),
    coordinates        varchar2(255 byte),
    height             number(*, 0),
    width              number(*, 0),
    start_with         varchar2(512 byte),
    end_with           varchar2(512 byte),
    transformation     varchar2(255 byte),
    logic              varchar2(2000 byte),
    created_by         varchar2(200 byte),
    created_date       timestamp(6),
    last_modified_date timestamp(6),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.gom_caseintake_mapping_pk on
    halodb.gom_form_configuration (
        id
    );

alter table halodb.gom_form_configuration
    add constraint gom_caseintake_mapping_pk
        primary key ( id )
            using index halodb.gom_caseintake_mapping_pk enable;


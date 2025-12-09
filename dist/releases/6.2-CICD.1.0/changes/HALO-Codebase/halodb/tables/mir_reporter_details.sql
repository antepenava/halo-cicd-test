-- liquibase formatted sql
-- changeset HALODB:1764329703137 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_reporter_details.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_reporter_details.sql:null:cebfd8946324a67b12fc07eb3b49a2e51e2d1d04:create

create table halodb.mir_reporter_details (
    mir_reporter_details_id      number default halo.seq_mir_reporter_details_pk.nextval not null enable,
    org_name                     varchar2(200 char),
    single_reg_num               varchar2(50 char),
    contact_first_name           varchar2(50 char),
    contact_last_name            varchar2(200 char),
    address                      varchar2(200 char),
    street                       varchar2(200 char),
    street_num                   varchar2(200 char),
    city                         varchar2(50 char),
    country                      varchar2(2 char),
    po_box                       varchar2(50 char),
    postcode                     varchar2(50 char),
    phone                        varchar2(50 char),
    fax                          varchar2(50 char),
    email_address                varchar2(255 char),
    mir_reporter_details_type_id number,
    map_org_entities_id          number,
    parent_org_name              varchar2(200 char),
    phone_extension              varchar2(50 char),
    alt_phone                    varchar2(50 char),
    alt_email                    varchar2(50 char),
    alt_phone_extension          varchar2(50 char),
    created_date                 timestamp(6) default current_timestamp not null enable,
    allow_contact_flag           number,
    last_modified_date           timestamp(6) default current_timestamp not null enable,
    alt_contact_first_name       varchar2(200 char),
    alt_contact_last_name        varchar2(200 char),
    inform_mdso_flag             number,
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_reporter_details on
    halodb.mir_reporter_details (
        mir_reporter_details_id
    );

alter table halodb.mir_reporter_details
    add constraint pk_mir_reporter_details
        primary key ( mir_reporter_details_id )
            using index halodb.pk_mir_reporter_details enable;


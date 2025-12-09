-- liquibase formatted sql
-- changeset HALODB:1764329696397 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_contact_info_reporter.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_contact_info_reporter.sql:null:738bdb94818be64594e05a5881e56f3be369a160:create

create table halodb.mir_contact_info_reporter (
    mir_contact_info_reporter_id          number default halo.seq_mir_contact_info_reporter_pk.nextval not null enable,
    mir_contact_info_auth_rep_details_id  number,
    mir_contact_info_mfr_rep_details_id   number,
    mir_contact_info_other_rep_details_id number,
    status_reporter                       varchar2(254 char),
    mir_reporter_details_type_id          number,
    other_reporter_type_text              varchar2(50 char),
    master_id                             number not null enable,
    revision                              number not null enable,
    created_date                          timestamp(6) default current_timestamp not null enable,
    last_modified_date                    timestamp(6) default current_timestamp not null enable,
    entity_id                             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_contact_info_reporter on
    halodb.mir_contact_info_reporter (
        mir_contact_info_reporter_id
    );

alter table halodb.mir_contact_info_reporter
    add constraint pk_mir_contact_info_reporter
        primary key ( mir_contact_info_reporter_id )
            using index halodb.pk_mir_contact_info_reporter enable;


-- liquibase formatted sql
-- changeset HALODB:1764329695701 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_admin_info.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_admin_info.sql:null:16a8a73c94dc365c7dcac7aad4671e58d39d8c97:create

create table halodb.mir_admin_info (
    mir_admin_info_id             number default halo.seq_mir_admin_info_pk.nextval not null enable,
    mir_contact_info_rep_ar_id    number,
    mir_contact_info_rep_mfr_id   number,
    mir_contact_info_rep_other_id number,
    nca_name                      varchar2(2000 char),
    nca_address                   varchar2(2000 char),
    nca_eudamed_num               varchar2(50 char),
    nca_ref_num                   varchar2(200 char),
    eudamed_ref_num               varchar2(50 char),
    report_date                   date,
    adverse_event_date_from       date,
    adverse_event_date_to         date,
    mfr_awareness_date            date,
    report_type                   varchar2(254 char),
    report_next_date              date,
    event_classification          varchar2(254 char),
    mfr_ref_num                   varchar2(300 char),
    fsca_mfr_internal_num         varchar2(50 char),
    fsca_incidence_ref_num        varchar2(50 char),
    fsca_nca_coordinating         varchar2(50 char),
    trend_other_nca_recipients    varchar2(2000 char),
    master_id                     number not null enable,
    revision                      number not null enable,
    created_date                  timestamp(6) default current_timestamp not null enable,
    last_modified_date            timestamp(6) default current_timestamp not null enable,
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_admin_info_id on
    halodb.mir_admin_info (
        mir_admin_info_id
    );

alter table halodb.mir_admin_info
    add constraint pk_mir_admin_info_id
        primary key ( mir_admin_info_id )
            using index halodb.pk_mir_admin_info_id enable;


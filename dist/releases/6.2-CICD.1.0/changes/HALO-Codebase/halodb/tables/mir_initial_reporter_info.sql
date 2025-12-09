-- liquibase formatted sql
-- changeset HALODB:1764329700026 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_initial_reporter_info.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_initial_reporter_info.sql:null:929a46bd8690ebbe7376b84c755e92726db6897b:create

create table halodb.mir_initial_reporter_info (
    mir_initial_reporter_info_id number default halo.seq_mir_initial_reporter_info_pk.nextval not null enable,
    mir_reporter_details_id      number,
    initial_reporter_role        varchar2(254 char),
    initial_reporter_role_other  varchar2(200 char),
    hc_fac_report_num            varchar2(200 char),
    master_id                    number not null enable,
    revision                     number not null enable,
    created_date                 timestamp(6) default current_timestamp not null enable,
    allow_contact_flag           number,
    last_modified_date           timestamp(6) default current_timestamp not null enable,
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_initial_reporter_info on
    halodb.mir_initial_reporter_info (
        mir_initial_reporter_info_id
    );

alter table halodb.mir_initial_reporter_info
    add constraint pk_mir_initial_reporter_info
        primary key ( mir_initial_reporter_info_id )
            using index halodb.pk_mir_initial_reporter_info enable;


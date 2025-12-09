-- liquibase formatted sql
-- changeset HALODB:1764329685715 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\import_trials.sql
-- sqlcl_snapshot src/database/halodb/tables/import_trials.sql:null:3f6505074a223c3feb234c5ebee2df9e55dbdf07:create

create table halodb.import_trials (
    trial_number    varchar2(50 char),
    product         varchar2(500 char),
    global_allergen varchar2(4000 char),
    objective       varchar2(4000 char),
    phase           varchar2(20 char),
    trial_type      varchar2(100 char),
    sponsor         varchar2(100 char),
    countries       varchar2(4000 char),
    status          varchar2(100 char),
    ictr            varchar2(20 char),
    lplv            varchar2(20 char),
    entity_id       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.import_trials_pk on
    halodb.import_trials (
        trial_number
    );

alter table halodb.import_trials
    add constraint import_trials_pk
        primary key ( trial_number )
            using index halodb.import_trials_pk enable;


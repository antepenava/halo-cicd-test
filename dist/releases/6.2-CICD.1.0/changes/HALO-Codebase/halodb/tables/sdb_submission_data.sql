-- liquibase formatted sql
-- changeset HALODB:1764329716671 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\sdb_submission_data.sql
-- sqlcl_snapshot src/database/halodb/tables/sdb_submission_data.sql:null:65a0d8d26c7e41d19cfeb159cc6bb1789c32cf9d:create

create table halodb.sdb_submission_data (
    id                         number default halo.sdb_submission_data_seq.nextval,
    submitdate                 varchar2(20 char),
    regreptrule                varchar2(255 char),
    country                    varchar2(100 char),
    destination                varchar2(255 char),
    duedate                    varchar2(20 char),
    submissiontype             varchar2(50 char),
    regreportid                varchar2(30 char),
    reportstatus               varchar2(100 char),
    sdbnumber                  varchar2(30 char),
    processed                  timestamp(6),
    process_record_id          number,
    reportform                 varchar2(100 char),
    process_record_revision    number default 1,
    serious                    number(1, 0),
    seriousnessdeath           number(1, 0),
    seriousnesslifethreatening number(1, 0),
    fulfillexpeditecriteria    varchar2(10 char),
    submissionversion          number,
    c11                        varchar2(255 char),
    product                    varchar2(255 char),
    eventllt                   number,
    coi                        varchar2(2 char),
    related                    number(1, 0),
    listed                     number(1, 0),
    case_id                    number,
    aware_date                 varchar2(20 char),
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    nullifyammend              number(1, 0)
)
    parallel;

create unique index halodb.sdb_submission_data_pk on
    halodb.sdb_submission_data (
        id
    );

alter table halodb.sdb_submission_data
    add constraint sdb_submission_data_id_nn check ( id is not null ) enable;

alter table halodb.sdb_submission_data
    add constraint sdb_submission_data_pk
        primary key ( id )
            using index halodb.sdb_submission_data_pk enable;


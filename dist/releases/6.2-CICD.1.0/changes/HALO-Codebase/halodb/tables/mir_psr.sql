-- liquibase formatted sql
-- changeset HALODB:1764329702403 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_psr.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_psr.sql:null:503e3e3973b2a234754e8b26b71b2597cae19d8d:create

create table halodb.mir_psr (
    mir_psr_id                    number default halo.seq_mir_psr_pk.nextval not null enable,
    master_id                     number not null enable,
    revision                      number not null enable,
    mir_psr_type_id               number,
    stage_based_on_id             number,
    created_date                  timestamp(6) default current_timestamp not null enable,
    submission_date               date,
    period_from                   date,
    period_to                     date,
    contact_first_name            varchar2(200 char),
    contact_last_name             varchar2(200 char),
    contact_email                 varchar2(500 char),
    device_model                  varchar2(500 char),
    manufacturer                  varchar2(500 char),
    rationale_type_id             number,
    fsca_mfr_internal_num         varchar2(50 char),
    fsca_eudamed_num              varchar2(50 char),
    dsvg_ref                      varchar2(50 char),
    mir_based_rationale           number,
    mir_psr_imdrf_codes           varchar2(255 char),
    imdrf_missing_narrative       varchar2(4000 char),
    requested_frequency           varchar2(50 char),
    requested_frequency_rationale varchar2(2000 char),
    important_change              number,
    important_change_rationale    varchar2(2000 char),
    mfr_analysis_changes          varchar2(2000 char),
    relevant_documentation_att    varchar2(2000 char),
    gmdn_code                     number,
    psr_ref_num                   varchar2(200 char),
    last_modified_date            timestamp(6) default current_timestamp not null enable,
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_psr on
    halodb.mir_psr (
        mir_psr_id
    );

alter table halodb.mir_psr
    add constraint pk_mir_psr
        primary key ( mir_psr_id )
            using index halodb.pk_mir_psr enable;


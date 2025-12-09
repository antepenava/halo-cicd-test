-- liquibase formatted sql
-- changeset HALODB:1764329684528 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\imdrf_load.sql
-- sqlcl_snapshot src/database/halodb/tables/imdrf_load.sql:null:69bd8e8eef6d00664fbd6760435d58f652ba1f81:create

create table halodb.imdrf_load (
    code               varchar2(10 char) not null enable,
    parent_code        varchar2(10 char),
    code_level         number,
    annex              varchar2(5 char),
    term               varchar2(4000 char),
    definition         varchar2(4000 char),
    non_imdrf_term     varchar2(100 char),
    status             varchar2(100 char),
    status_desc        varchar2(4000 char),
    primary_category   varchar2(4000 char),
    secondary_category varchar2(4000 char),
    fda_code           number,
    ncit_code          varchar2(10 char),
    meddra_code        number,
    created_date       timestamp(6) default current_timestamp,
    modified_date      timestamp(6),
    nullified_date     timestamp(6),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
no inmemory;


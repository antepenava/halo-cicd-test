-- liquibase formatted sql
-- changeset HALODB:1764329684158 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\imdrf.sql
-- sqlcl_snapshot src/database/halodb/tables/imdrf.sql:null:0aaad4a407a5f04bea9d0f9164bb60b2635ece16:create

create table halodb.imdrf (
    code               varchar2(10 char),
    parent_code        varchar2(10 char),
    code_level         number,
    annex              varchar2(5 char),
    term               varchar2(1000 char),
    definition         varchar2(1500 char),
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
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ),
    imdrf_id           number default halo.seq_imdrf_pk.nextval not null enable
)
no inmemory;

create unique index halodb.idx_pk_imdrf on
    halodb.imdrf (
        entity_id,
        code
    );

alter table halodb.imdrf
    add constraint pk_imdrf
        primary key ( entity_id,
                      code )
            using index halodb.idx_pk_imdrf enable;


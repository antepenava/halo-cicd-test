-- liquibase formatted sql
-- changeset HALODB:1764329684618 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\imdrf_load_bak.sql
-- sqlcl_snapshot src/database/halodb/tables/imdrf_load_bak.sql:null:d561525eff9f7db7371bd06f0cd1ce957fcc1207:create

create table halodb.imdrf_load_bak (
    code               varchar2(10 char) not null enable,
    parent_code        varchar2(10 char),
    code_level         number,
    annex              varchar2(5 char),
    term               varchar2(100 char),
    definition         varchar2(1000 char),
    non_imdrf_term     varchar2(100 char),
    status             varchar2(60 char),
    status_desc        varchar2(1000 char),
    primary_category   varchar2(1000 char),
    secondary_category varchar2(1000 char),
    entity_id          number not null enable,
    fda_code           number,
    ncit_code          varchar2(10 char),
    meddra_code        number,
    created_date       timestamp(6),
    modified_date      timestamp(6),
    nullified_date     timestamp(6),
    last_modified_date timestamp(6) not null enable
);


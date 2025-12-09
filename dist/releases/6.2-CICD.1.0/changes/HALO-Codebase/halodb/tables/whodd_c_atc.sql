-- liquibase formatted sql
-- changeset HALODB:1764329723236 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_atc.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_atc.sql:null:062745ca142140ee402dd54bf0b20d51f97855da:create

create table halodb.whodd_c_atc (
    atc_code           varchar2(10 char),
    atc_level          varchar2(1 char),
    atc_text           varchar2(110 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    parent_atc_code    varchar2(10 char),
    count_mp           number,
    count_mp_cum       number,
    whodd_c_atc_id     number default halo.seq_whodd_c_atc_pk.nextval not null enable,
    whodd_c_version_id number not null enable,
    row_hash           number(10, 0)
)
    parallel;


-- liquibase formatted sql
-- changeset HALODB:1764329689683 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_intl_ord_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_intl_ord_load.sql:null:e249ec4dd4feacc5cf177debb90c5a3afcadf7ce:create

create table halodb.meddra_intl_ord_load (
    meddra_version     number(8, 1) not null enable,
    language_code      varchar2(5 char) not null enable,
    intl_ord_code      number(20, 0) not null enable,
    soc_code           number(8, 0) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;


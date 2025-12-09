-- liquibase formatted sql
-- changeset HALODB:1764329688624 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_history_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_history_load.sql:null:311c49af97c8788217f734bb05bfbc0dc0766902:create

create table halodb.meddra_history_load (
    meddra_version        number(8, 1) not null enable,
    language_code         varchar2(5 char) not null enable,
    term_code             number(20, 0) not null enable,
    term_name             varchar2(4000 char) not null enable,
    term_addition_version varchar2(100 char) not null enable,
    term_type             varchar2(80 char) not null enable,
    llt_currency          number(1, 0),
    action                varchar2(20 char) not null enable,
    last_modified_date    timestamp(6) default current_timestamp not null enable,
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;


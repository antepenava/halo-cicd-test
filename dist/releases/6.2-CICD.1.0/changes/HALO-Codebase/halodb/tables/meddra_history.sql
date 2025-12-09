-- liquibase formatted sql
-- changeset HALODB:1764329688471 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_history.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_history.sql:null:b2f25da63d36bbc1c1228ef23a655dae480f4a33:create

create table halodb.meddra_history (
    meddra_history_id     number default halo.seq_meddra_history_pk.nextval not null enable,
    meddra_version        number(8, 1) not null enable,
    language_code         varchar2(5 char) not null enable,
    term_code             number(20, 0) not null enable,
    term_name             varchar2(1500 char) not null enable,
    term_addition_version varchar2(5 char) not null enable,
    term_type             varchar2(4 char) not null enable,
    llt_currency          number(1, 0),
    action                varchar2(1 char) not null enable,
    last_modified_date    timestamp(6) default current_timestamp not null enable,
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    comment_history       varchar2(4000 char)
)
    parallel;


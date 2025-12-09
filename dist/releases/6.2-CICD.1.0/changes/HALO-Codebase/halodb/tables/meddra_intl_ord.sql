-- liquibase formatted sql
-- changeset HALODB:1764329689555 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_intl_ord.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_intl_ord.sql:null:b176e5ad0b24d86c225f5ccc118bdfee17db7a1c:create

create table halodb.meddra_intl_ord (
    meddra_version     number(8, 1) not null enable,
    language_code      varchar2(5 char) not null enable,
    intl_ord_code      number(20, 0) not null enable,
    soc_code           number(8, 0) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    comment_intl_ord   varchar2(4000 char),
    meddra_intl_ord_id number default ( halo.seq_meddra_intl_ord_pk.nextval ) not null enable
)
    parallel;


-- liquibase formatted sql
-- changeset HALODB:1764329691919 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_seq_intl_ord_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_seq_intl_ord_load.sql:null:bf48653d074f89aa1bfb12bed9b191b1544e0663:create

create table halodb.meddra_seq_intl_ord_load (
    meddra_version        number(8, 1) not null enable,
    language_code         varchar2(5 char) not null enable,
    intl_ord_version_date date not null enable,
    intl_ord_action_code  varchar2(1 char) not null enable,
    intl_ord_mod_fld_num  varchar2(20 char),
    intl_ord_code         number not null enable,
    soc_code              number not null enable,
    last_modified_date    timestamp(6) default current_timestamp not null enable,
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);


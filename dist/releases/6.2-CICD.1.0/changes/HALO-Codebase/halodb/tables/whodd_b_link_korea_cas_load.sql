-- liquibase formatted sql
-- changeset HALODB:1764329721749 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_link_korea_cas_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_link_korea_cas_load.sql:null:af47cd88756293156a76eb1a5b80927b7ac52ebb:create

create table halodb.whodd_b_link_korea_cas_load (
    cas_num            varchar2(10 char),
    kr_substance_code  varchar2(7 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
);


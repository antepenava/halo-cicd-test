-- liquibase formatted sql
-- changeset HALODB:1764329721521 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_link_korea_cas.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_link_korea_cas.sql:null:414ecaad0dd85e0e4485bfb61a8064c41771beea:create

create table halodb.whodd_b_link_korea_cas (
    cas_num                       varchar2(10 char),
    kr_substance_code             varchar2(7 char),
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date            timestamp(6) default current_timestamp not null enable,
    whodd_b_link_korea_cas_id     number default halo.seq_whodd_b_link_korea_cas_pk.nextval not null enable,
    whodd_b_link_korea_version_id number,
    row_hash                      number(10, 0)
);


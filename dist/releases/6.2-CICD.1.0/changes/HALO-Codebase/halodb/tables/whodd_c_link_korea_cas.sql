-- liquibase formatted sql
-- changeset HALODB:1764329724505 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_link_korea_cas.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_link_korea_cas.sql:null:6a072bdd4a96a1e91b385d22bc466c3139d85acb:create

create table halodb.whodd_c_link_korea_cas (
    cas_num                       varchar2(10 char),
    kr_substance_code             varchar2(7 char),
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date            timestamp(6) default current_timestamp not null enable,
    whodd_c_link_korea_cas_id     number default halo.seq_whodd_c_link_korea_cas_pk.nextval not null enable,
    whodd_c_link_korea_version_id number,
    row_hash                      number(10, 0)
)
    parallel;


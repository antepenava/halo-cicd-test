-- liquibase formatted sql
-- changeset HALODB:1764329729899 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_unit_l.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_unit_l.sql:null:460d8f0ed4899835831ba357628e13fe93911c80:create

create table halodb.whodd_c_unit_l (
    unit_id            varchar2(10 char),
    unit_text          varchar2(100 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    whodd_c_unit_l_id  number default halo.seq_whodd_c_unit_l_pk.nextval not null enable,
    whodd_c_version_id number not null enable,
    row_hash           number(10, 0)
)
    parallel;


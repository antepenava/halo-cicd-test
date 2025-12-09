-- liquibase formatted sql
-- changeset HALODB:1764329730326 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_unit_x.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_unit_x.sql:null:06836d369c077602bf4b7f8e000b70224040cd52:create

create table halodb.whodd_c_unit_x (
    unit_id            varchar2(10 char),
    unit_text          varchar2(40 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    whodd_c_unit_x_id  number default halo.seq_whodd_c_unit_x_pk.nextval not null enable,
    whodd_c_version_id number not null enable,
    row_hash           number(10, 0)
)
    parallel;


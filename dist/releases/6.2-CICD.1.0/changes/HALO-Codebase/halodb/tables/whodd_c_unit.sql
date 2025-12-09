-- liquibase formatted sql
-- changeset HALODB:1764329729552 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_unit.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_unit.sql:null:c4822359411fbaca8f200ccb52709b1ada5a8b65:create

create table halodb.whodd_c_unit (
    unit_id            varchar2(10 char),
    unit_text          varchar2(40 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    whodd_c_unit_id    number default halo.seq_whodd_c_unit_pk.nextval not null enable,
    whodd_c_version_id number not null enable,
    row_hash           number(10, 0)
)
    parallel;


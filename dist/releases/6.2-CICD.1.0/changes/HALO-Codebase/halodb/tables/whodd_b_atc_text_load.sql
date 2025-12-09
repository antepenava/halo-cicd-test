-- liquibase formatted sql
-- changeset HALODB:1764329720320 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_atc_text_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_atc_text_load.sql:null:553c3820ad391cf9e04a5e010f6e02a97831f6f9:create

create table halodb.whodd_b_atc_text_load (
    atc_code           varchar2(7 char),
    atc_level          varchar2(1 char),
    atc_text           varchar2(110 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    language_code      varchar2(2 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
);


-- liquibase formatted sql
-- changeset HALODB:1764329638272 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\adr_reaction_field.sql
-- sqlcl_snapshot src/database/halodb/tables/adr_reaction_field.sql:null:78bae865bf8246ffb7d0b63b719ac62462ea1108:create

create table halodb.adr_reaction_field (
    adr_reaction_id       number,
    adr_reaction_field_id number default halo.seq_adr_reaction_field_pk.nextval not null enable,
    field_name            varchar2(100 char),
    field_value           varchar2(2000 char),
    last_modified_date    timestamp(6) not null enable,
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.adr_reaction_field_pk on
    halodb.adr_reaction_field (
        adr_reaction_field_id
    );

alter table halodb.adr_reaction_field
    add constraint adr_reaction_field_pk
        primary key ( adr_reaction_field_id )
            using index halodb.adr_reaction_field_pk enable;


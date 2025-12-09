-- liquibase formatted sql
-- changeset HALODB:1764329702872 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_psr_participating_country.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_psr_participating_country.sql:null:09e51a2a28e3d34e519c7c82cc32a5599bfa469d:create

create table halodb.mir_psr_participating_country (
    mir_psr_participating_country_id number default halo.seq_mir_psr_participating_country_pk.nextval not null enable,
    mir_psr_id                       number,
    country_value                    varchar2(254 char),
    last_modified_date               timestamp(6) default current_timestamp not null enable,
    entity_id                        number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_psr_part_country on
    halodb.mir_psr_participating_country (
        mir_psr_participating_country_id
    );

alter table halodb.mir_psr_participating_country
    add constraint pk_mir_psr_part_country
        primary key ( mir_psr_participating_country_id )
            using index halodb.pk_mir_psr_part_country enable;


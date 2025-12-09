-- liquibase formatted sql
-- changeset HALODB:1764329696617 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_dev_distrib_country.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_dev_distrib_country.sql:null:9c406e8395f63ae80e7f9c57525eb576dd1f54da:create

create table halodb.mir_dev_distrib_country (
    mir_dev_distrib_country_id number default halo.seq_mir_dev_distrib_country_pk.nextval not null enable,
    mir_device_info_id         number,
    country_region_type_id     number,
    country_value              varchar2(4000 char),
    last_modified_date         timestamp(6) default current_timestamp not null enable,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_dev_distrib_country on
    halodb.mir_dev_distrib_country (
        mir_dev_distrib_country_id
    );

alter table halodb.mir_dev_distrib_country
    add constraint pk_mir_dev_distrib_country
        primary key ( mir_dev_distrib_country_id )
            using index halodb.pk_mir_dev_distrib_country enable;


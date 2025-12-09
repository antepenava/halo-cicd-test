-- liquibase formatted sql
-- changeset HALODB:1764329647731 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_dev_distrib_country.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_dev_distrib_country.sql:null:39004298f105cef047dbea6127c58836d705f301:create

create table halodb.gom_dev_distrib_country (
    gom_dev_distrib_country_id number default halo.seq_gom_dev_distrib_country_pk.nextval not null enable,
    gom_e2br3_g_k_device_id    number,
    country_region_type_id     number,
    country_value              varchar2(4000 char),
    last_modified_date         timestamp(6) default current_timestamp not null enable,
    created_date               timestamp(6) default current_timestamp not null enable,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_gom_dev_distrib_country on
    halodb.gom_dev_distrib_country (
        gom_dev_distrib_country_id
    );

alter table halodb.gom_dev_distrib_country
    add constraint pk_gom_dev_distrib_country
        primary key ( gom_dev_distrib_country_id )
            using index halodb.pk_gom_dev_distrib_country enable;


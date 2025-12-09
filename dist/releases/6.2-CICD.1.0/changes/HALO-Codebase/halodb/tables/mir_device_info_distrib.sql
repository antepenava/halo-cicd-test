-- liquibase formatted sql
-- changeset HALODB:1764329698637 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_device_info_distrib.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_device_info_distrib.sql:null:6b1ac69d443afa6a5f6ed00bbe220b7c00f69f15:create

create table halodb.mir_device_info_distrib (
    mir_device_info_distrib_id number default halo.seq_mir_device_info_distrib_pk.nextval not null enable,
    mir_device_info_id         number,
    distrib_outside_eu         varchar2(2000 char),
    distrib_all_countries_flag number,
    last_modified_date         timestamp(6) default current_timestamp not null enable,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_device_info_distrib on
    halodb.mir_device_info_distrib (
        mir_device_info_distrib_id
    );

alter table halodb.mir_device_info_distrib
    add constraint pk_mir_device_info_distrib
        primary key ( mir_device_info_distrib_id )
            using index halodb.pk_mir_device_info_distrib enable;


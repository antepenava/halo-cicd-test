-- liquibase formatted sql
-- changeset HALODB:1764329641251 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gmdn_ct.sql
-- sqlcl_snapshot src/database/halodb/tables/gmdn_ct.sql:null:fd3c72dd6843737dcaad6c96da0f97f28f7a855b:create

create table halodb.gmdn_ct (
    gmdn_ct_code       varchar2(60 char) default null not null enable,
    gmdn_ct_name       varchar2(200 char),
    gmdn_ct_definition varchar2(2000 char),
    created_date       date default current_timestamp not null enable,
    modified_date      date,
    nullified_date     date,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gmdn_ct_id         number default halo.seq_gmdn_ct_pk.nextval not null enable
);

create unique index halodb.pk_gmdn_ct_code on
    halodb.gmdn_ct (
        gmdn_ct_code
    );

alter table halodb.gmdn_ct
    add constraint pk_gmdn_ct_code
        primary key ( gmdn_ct_code )
            using index halodb.pk_gmdn_ct_code enable;


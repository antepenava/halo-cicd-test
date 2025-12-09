-- liquibase formatted sql
-- changeset HALODB:1764329642120 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gmdn_term.sql
-- sqlcl_snapshot src/database/halodb/tables/gmdn_term.sql:null:493d832e8213484cf18efeef7d530873b17eb1ff:create

create table halodb.gmdn_term (
    gmdn_code          number default null not null enable,
    gmdn_name          varchar2(200 char) not null enable,
    gmdn_definition    varchar2(2000 char),
    gmdn_term_is_ivd   number,
    deprecated_flag    number,
    created_date       date default current_timestamp,
    modified_date      date,
    nullified_date     date,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gmdn_term_id       number default halo.seq_gmdn_term_pk.nextval not null enable
);

create unique index halodb.pk_gmdn_code on
    halodb.gmdn_term (
        gmdn_code
    );

alter table halodb.gmdn_term
    add constraint pk_gmdn_code
        primary key ( gmdn_code )
            using index halodb.pk_gmdn_code enable;


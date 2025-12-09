-- liquibase formatted sql
-- changeset HALODB:1764329641729 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gmdn_ct_x_term.sql
-- sqlcl_snapshot src/database/halodb/tables/gmdn_ct_x_term.sql:null:806b1018934f232c6ff701eb131596e15f8e05f3:create

create table halodb.gmdn_ct_x_term (
    gmdn_ct_code       varchar2(60 char) not null enable,
    gmdn_code          number not null enable,
    created_date       date default current_timestamp,
    nullified_date     date,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gmdn_ct_x_term_id  number default halo.seq_gmdn_ct_x_term_pk.nextval not null enable
);

create unique index halodb.pk_gmdn_ct_x_term on
    halodb.gmdn_ct_x_term (
        gmdn_ct_code,
        gmdn_code
    );

alter table halodb.gmdn_ct_x_term
    add constraint pk_gmdn_ct_x_term
        primary key ( gmdn_ct_code,
                      gmdn_code )
            using index halodb.pk_gmdn_ct_x_term enable;


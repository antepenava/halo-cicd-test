-- liquibase formatted sql
-- changeset HALODB:1764329724765 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_link_korea_cas_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_link_korea_cas_load.sql:null:8cc0b652514dd0f891826c2c1816113b8509edc1:create

create table halodb.whodd_c_link_korea_cas_load (
    cas_num            varchar2(10 char),
    kr_substance_code  varchar2(7 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
)
    parallel;


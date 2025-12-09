-- liquibase formatted sql
-- changeset HALODB:1764329724415 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_ingredient_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_ingredient_load.sql:null:fbcf9d7242cb871a623329243e548f535ca1974a:create

create table halodb.whodd_c_ingredient_load (
    ingredient_id      varchar2(10 char),
    create_date        varchar2(8 char),
    substance_id       varchar2(10 char),
    quantity_1         varchar2(15 char),
    quantity_2         varchar2(15 char),
    unit_id            varchar2(10 char),
    pharm_prod_id      varchar2(10 char),
    med_prod_id        varchar2(10 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
)
    parallel;


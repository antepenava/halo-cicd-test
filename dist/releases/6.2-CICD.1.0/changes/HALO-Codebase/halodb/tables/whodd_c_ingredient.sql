-- liquibase formatted sql
-- changeset HALODB:1764329724155 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_ingredient.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_ingredient.sql:null:80b3510d6a3a6021c78f85ca071b7458e7394871:create

create table halodb.whodd_c_ingredient (
    ingredient_id         varchar2(10 char),
    create_date           varchar2(8 char),
    substance_id          varchar2(10 char),
    quantity_1            varchar2(15 char),
    quantity_2            varchar2(15 char),
    unit_id               varchar2(10 char),
    pharm_prod_id         varchar2(10 char),
    med_prod_id           varchar2(10 char),
    language_code         varchar2(5 char),
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date    timestamp(6) default current_timestamp not null enable,
    whodd_c_ingredient_id number default halo.seq_whodd_c_ingredient_pk.nextval not null enable,
    whodd_c_version_id    number not null enable,
    row_hash              number(10, 0)
)
    parallel;


-- liquibase formatted sql
-- changeset HALODB:1764329727190 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_pharma_prod_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_pharma_prod_load.sql:null:e4fd2df02d80d9d3da2d3f78e0ee244b6f5a44f8:create

create table halodb.whodd_c_pharma_prod_load (
    pharma_prod_id     varchar2(10 char),
    pharma_form_id     varchar2(10 char),
    route_of_admin     varchar2(10 char),
    med_prod_id        varchar2(10 char),
    num_of_ing         varchar2(2 char),
    create_date        varchar2(8 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
)
    parallel;


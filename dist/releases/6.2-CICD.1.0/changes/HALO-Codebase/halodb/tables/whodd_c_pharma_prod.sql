-- liquibase formatted sql
-- changeset HALODB:1764329726897 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_pharma_prod.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_pharma_prod.sql:null:3d7ee6b44107654d9f19ad66b0006896ff6d5e49:create

create table halodb.whodd_c_pharma_prod (
    pharma_prod_id         varchar2(10 char),
    pharma_form_id         varchar2(10 char),
    route_of_admin         varchar2(10 char),
    med_prod_id            varchar2(10 char),
    num_of_ing             varchar2(2 char),
    create_date            varchar2(8 char),
    language_code          varchar2(5 char),
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date     timestamp(6) default current_timestamp not null enable,
    ings                   varchar2(4000 char),
    ings_str               varchar2(4000 char),
    ings_phf               varchar2(4000 char),
    ings_str_phf           varchar2(4000 char),
    str_only               varchar2(4000 char),
    whodd_c_pharma_prod_id number default halo.seq_whodd_c_pharma_prod_pk.nextval not null enable,
    whodd_c_version_id     number not null enable,
    row_hash               number(10, 0)
)
    parallel;


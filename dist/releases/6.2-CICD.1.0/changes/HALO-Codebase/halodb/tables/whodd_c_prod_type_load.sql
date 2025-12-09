-- liquibase formatted sql
-- changeset HALODB:1764329727875 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_prod_type_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_prod_type_load.sql:null:39299b7f0f68216c097d87f2c07844d758afc828:create

create table halodb.whodd_c_prod_type_load (
    prd_type_id        varchar2(10 char),
    prd_text           varchar2(80 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
)
    parallel;


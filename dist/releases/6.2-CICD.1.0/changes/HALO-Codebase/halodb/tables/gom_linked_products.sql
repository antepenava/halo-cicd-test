-- liquibase formatted sql
-- changeset HALODB:1764329662207 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_linked_products.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_linked_products.sql:null:77e0707c86e8e253926ae475015c524732ee2067:create

create table halodb.gom_linked_products (
    linked_product_id  number default halo.gom_linked_products_seq.nextval,
    linked_master_id   number,
    linked_revision    number,
    prod_code          varchar2(60 char),
    indication_name    varchar2(2000 char),
    created_date       timestamp(6) default on null current_timestamp not null enable,
    entity_id          number default 1,
    last_modified_date timestamp(6) default on null current_timestamp not null enable
);

alter table halodb.gom_linked_products add primary key ( linked_product_id )
    using index enable;


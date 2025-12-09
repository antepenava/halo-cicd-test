-- liquibase formatted sql
-- changeset HALODB:1764329716214 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\sales_mart_dataqueryrun_dec_ll.sql
-- sqlcl_snapshot src/database/halodb/tables/sales_mart_dataqueryrun_dec_ll.sql:null:74831ea88b7af27c1517c26ec67f7299b69bb236:create

create table halodb.sales_mart_dataqueryrun_dec_ll (
    product_id                  number(20, 0),
    receipt_date                date,
    source                      varchar2(255 byte),
    region                      varchar2(255 byte),
    country                     varchar2(255 byte),
    product                     varchar2(255 byte),
    formulation                 varchar2(255 byte),
    strength                    varchar2(255 byte),
    pcs                         number(20, 0),
    treatments                  number(20, 0),
    treatment_cycles            number(20, 0),
    patients                    number(20, 0),
    doses                       number(20, 0),
    number_of_devices_on_market number(20, 0),
    cretaed_date                timestamp(6),
    updated_date                timestamp(6),
    created_by                  varchar2(255 byte),
    updated_by                  varchar2(255 byte),
    entity_id                   number(20, 0) default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.sales_mart_dataqueryrun_dec_ll add primary key ( product_id )
    using index enable;


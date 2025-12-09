-- liquibase formatted sql
-- changeset HALODB:1764329670713 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_rms_x_product.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_rms_x_product.sql:null:a9fc3a29efc51e165f1668e740fedff640cc4600:create

create table halodb.gom_rms_x_product (
    rxp_id             number default halo.gom_rms_x_product_seq.nextval not null enable,
    rxp_rmsid          number,
    rxp_productid      number,
    rxp_productdesc    varchar2(255 char),
    rms_revision       number default 1 not null enable,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;


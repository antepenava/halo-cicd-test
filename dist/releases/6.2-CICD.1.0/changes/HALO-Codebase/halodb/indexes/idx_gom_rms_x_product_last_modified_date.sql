-- liquibase formatted sql
-- changeset HALODB:1764329141698 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rms_x_product_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rms_x_product_last_modified_date.sql:null:83db5fc97ca588b8747f7ef1a13e8d1771c3c34e:create

create index halodb.idx_gom_rms_x_product_last_modified_date on
    halodb.gom_rms_x_product (
        last_modified_date
    );


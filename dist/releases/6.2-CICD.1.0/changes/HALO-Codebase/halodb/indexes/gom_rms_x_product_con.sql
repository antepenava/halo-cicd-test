-- liquibase formatted sql
-- changeset HALODB:1764329098706 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_rms_x_product_con.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_rms_x_product_con.sql:null:5e738f8ca4caa2b4163d438395331b22fabd044a:create

create unique index halodb.gom_rms_x_product_con on
    halodb.gom_rms_x_product (
        rxp_rmsid,
        rxp_productid,
        rms_revision,
        entity_id
    );


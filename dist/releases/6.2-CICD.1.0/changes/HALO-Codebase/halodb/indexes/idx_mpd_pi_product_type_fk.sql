-- liquibase formatted sql
-- changeset HALODB:1764329234418 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_product_type_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_product_type_fk.sql:null:3bec4ccd641e564f016d592ea76d8448a81435c0:create

create index halodb.idx_mpd_pi_product_type_fk on
    halodb.mpd_pi (
        product_type_id
    );


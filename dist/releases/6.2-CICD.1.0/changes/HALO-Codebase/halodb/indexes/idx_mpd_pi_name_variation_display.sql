-- liquibase formatted sql
-- changeset HALODB:1764329234076 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_name_variation_display.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_name_variation_display.sql:null:fba5cf2bcb8826206ab7cf9c98fb7b75a7bee166:create

create index halodb.idx_mpd_pi_name_variation_display on
    halodb.mpd_pi (
        product_name_variation_display
    );


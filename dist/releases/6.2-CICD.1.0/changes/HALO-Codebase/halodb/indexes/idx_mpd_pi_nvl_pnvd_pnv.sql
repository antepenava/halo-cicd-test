-- liquibase formatted sql
-- changeset HALODB:1764329234279 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_nvl_pnvd_pnv.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_nvl_pnvd_pnv.sql:null:c9f7e5390d362baa24dc0ce531115187204b277b:create

create index halodb.idx_mpd_pi_nvl_pnvd_pnv on
    halodb.mpd_pi ( nvl(product_name_variation_display, product_name_variation) );


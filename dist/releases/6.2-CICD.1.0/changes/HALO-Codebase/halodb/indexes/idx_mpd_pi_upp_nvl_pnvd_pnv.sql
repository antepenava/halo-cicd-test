-- liquibase formatted sql
-- changeset HALODB:1764329234883 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_upp_nvl_pnvd_pnv.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_upp_nvl_pnvd_pnv.sql:null:f20a7cff972d61eb42431c59e0c3ac4023df0339:create

create index halodb.idx_mpd_pi_upp_nvl_pnvd_pnv on
    halodb.mpd_pi ( upper(nvl(product_name_variation_display, product_name_variation)) );


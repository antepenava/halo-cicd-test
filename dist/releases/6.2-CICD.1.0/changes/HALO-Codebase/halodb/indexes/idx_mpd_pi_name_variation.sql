-- liquibase formatted sql
-- changeset HALODB:1764329234021 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_name_variation.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_name_variation.sql:null:22de7c4f1b1804d6f65bdb667848adc3c56dcca1:create

create index halodb.idx_mpd_pi_name_variation on
    halodb.mpd_pi (
        product_name_variation
    );


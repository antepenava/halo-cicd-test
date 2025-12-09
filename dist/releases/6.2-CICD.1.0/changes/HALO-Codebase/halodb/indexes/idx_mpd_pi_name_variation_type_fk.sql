-- liquibase formatted sql
-- changeset HALODB:1764329234139 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_name_variation_type_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_name_variation_type_fk.sql:null:4aed016ec38b62efd0eeedcbea8c230608bfde40:create

create index halodb.idx_mpd_pi_name_variation_type_fk on
    halodb.mpd_pi (
        name_variation_type_id
    );


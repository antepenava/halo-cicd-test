-- liquibase formatted sql
-- changeset HALODB:1764329236112 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_sci_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_sci_code.sql:null:f5d5bca837c970e9283be3c04de23ce61539871e:create

create index halodb.idx_mpd_sci_ing_grp_sci_code on
    halodb.mpd_sci_ing_grp (
        scientific_code
    );


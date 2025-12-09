-- liquibase formatted sql
-- changeset HALODB:1764329235800 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_ing_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_ing_last_modified_date.sql:null:6442699a1e1f12410135d08b4823d8827941c811:create

create index halodb.idx_mpd_sci_ing_grp_ing_last_modified_date on
    halodb.mpd_sci_ing_grp_ing (
        last_modified_date
    );


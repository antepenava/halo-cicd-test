-- liquibase formatted sql
-- changeset HALODB:1764329235862 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_ing_master_rev.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_ing_master_rev.sql:null:cfa2178a4813316ec6e4aa11765f45030b6357ce:create

create index halodb.idx_mpd_sci_ing_grp_ing_master_rev on
    halodb.mpd_sci_ing_grp_ing (
        master_id,
        revision
    );


-- liquibase formatted sql
-- changeset HALODB:1764329236051 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_master_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_master_id.sql:null:4c650ef7b5edb2572968f51a1c2b5cdcd4eb4e70:create

create index halodb.idx_mpd_sci_ing_grp_master_id on
    halodb.mpd_sci_ing_grp (
        master_id
    );


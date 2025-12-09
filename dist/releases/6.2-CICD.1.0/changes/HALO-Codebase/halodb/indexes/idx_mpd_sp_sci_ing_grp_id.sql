-- liquibase formatted sql
-- changeset HALODB:1764329239161 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_sci_ing_grp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_sci_ing_grp_id.sql:null:0f68a8a027e367b45771563de3f310d19d81caec:create

create index halodb.idx_mpd_sp_sci_ing_grp_id on
    halodb.mpd_sp (
        mpd_sci_ing_grp_id
    );


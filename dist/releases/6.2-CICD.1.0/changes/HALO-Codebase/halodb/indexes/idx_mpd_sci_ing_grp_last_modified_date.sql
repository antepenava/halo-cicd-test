-- liquibase formatted sql
-- changeset HALODB:1764329235991 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_last_modified_date.sql:null:d3d28549bd72507fb578c5b02f01c6d3475ef27f:create

create index halodb.idx_mpd_sci_ing_grp_last_modified_date on
    halodb.mpd_sci_ing_grp (
        last_modified_date
    );


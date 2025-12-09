-- liquibase formatted sql
-- changeset HALODB:1764329236177 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_slc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_slc.sql:null:9064cdf206c58cd8b025e705fb9809dcf872a629:create

create index halodb.idx_mpd_sci_ing_grp_slc on
    halodb.mpd_sci_ing_grp (
        sender_local_code
    );


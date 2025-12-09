-- liquibase formatted sql
-- changeset HALODB:1764329236240 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_source_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_source_id.sql:null:3510f9141358d7a811a991cf79e3870470417863:create

create index halodb.idx_mpd_sci_ing_grp_source_id on
    halodb.mpd_sci_ing_grp (
        mpd_st_source_id
    );


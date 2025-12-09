-- liquibase formatted sql
-- changeset HALODB:1764329244357 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_fk.sql:null:19a88b701df92d651371ee8bc8731b1fbe191211:create

create index halodb.idx_mpd_substance_fk on
    halodb.mpd_substance_name (
        mpd_substance_id
    );


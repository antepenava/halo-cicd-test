-- liquibase formatted sql
-- changeset HALODB:1764329247101 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_pn_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_pn_u.sql:null:5ac7716d976adc6448b423e0ad0e9d96d93ce0e5:create

create index halodb.idx_mpd_substance_pn_u on
    halodb.mpd_substance ( upper(substance_preferred_name) );


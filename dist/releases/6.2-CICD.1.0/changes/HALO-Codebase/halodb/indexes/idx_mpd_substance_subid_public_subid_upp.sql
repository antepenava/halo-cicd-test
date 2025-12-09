-- liquibase formatted sql
-- changeset HALODB:1764329247866 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_subid_public_subid_upp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_subid_public_subid_upp.sql:null:21b695baa5289d10d168be6afe6af4562dd2d5d3:create

create index halodb.idx_mpd_substance_subid_public_subid_upp on
    halodb.mpd_substance_subid ( upper(public_subid) );


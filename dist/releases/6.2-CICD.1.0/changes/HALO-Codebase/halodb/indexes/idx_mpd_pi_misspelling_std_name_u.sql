-- liquibase formatted sql
-- changeset HALODB:1764329233698 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_misspelling_std_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_misspelling_std_name_u.sql:null:7cb25653151d1f2c98e1f29539fc39cb10ce7ac9:create

create index halodb.idx_mpd_pi_misspelling_std_name_u on
    halodb.mpd_pi_misspelling ( upper(standard_name) );


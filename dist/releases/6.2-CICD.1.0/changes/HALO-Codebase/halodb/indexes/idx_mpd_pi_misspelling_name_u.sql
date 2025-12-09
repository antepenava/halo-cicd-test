-- liquibase formatted sql
-- changeset HALODB:1764329233514 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_misspelling_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_misspelling_name_u.sql:null:1e9264f34aa5023d3f7264af831c524141b9bff4:create

create index halodb.idx_mpd_pi_misspelling_name_u on
    halodb.mpd_pi_misspelling ( upper(misspelling_name) );


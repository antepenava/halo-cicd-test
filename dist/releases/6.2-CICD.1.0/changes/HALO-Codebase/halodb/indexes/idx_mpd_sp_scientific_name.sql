-- liquibase formatted sql
-- changeset HALODB:1764329239282 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_scientific_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_scientific_name.sql:null:8dac8acc985ef49d3001750b17bae1da84e014f4:create

create index halodb.idx_mpd_sp_scientific_name on
    halodb.mpd_sp ( substr(scientific_name, 1, 1500) );


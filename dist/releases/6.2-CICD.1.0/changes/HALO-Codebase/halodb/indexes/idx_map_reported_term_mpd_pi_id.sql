-- liquibase formatted sql
-- changeset HALODB:1764329172155 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_term_mpd_pi_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_term_mpd_pi_id.sql:null:78c0a9d426852dfcbcf74c0ca519f527d9b07700:create

create index halodb.idx_map_reported_term_mpd_pi_id on
    halodb.map_reported_term (
        mpd_pi_id
    );


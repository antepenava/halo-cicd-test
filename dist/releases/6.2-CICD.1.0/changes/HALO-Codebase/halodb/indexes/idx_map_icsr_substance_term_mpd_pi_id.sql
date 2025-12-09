-- liquibase formatted sql
-- changeset HALODB:1764329171524 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_icsr_substance_term_mpd_pi_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_icsr_substance_term_mpd_pi_id.sql:null:e9972be1ab6ee37ecbada060a5138adf028f1296:create

create index halodb.idx_map_icsr_substance_term_mpd_pi_id on
    halodb.map_icsr_substance_term (
        mpd_substance_id
    );


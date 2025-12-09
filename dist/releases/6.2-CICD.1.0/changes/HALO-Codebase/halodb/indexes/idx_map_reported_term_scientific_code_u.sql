-- liquibase formatted sql
-- changeset HALODB:1764329172516 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_term_scientific_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_term_scientific_code_u.sql:null:bee00d0ee95fa5853b5048155221ef4463842340:create

create index halodb.idx_map_reported_term_scientific_code_u on
    halodb.map_reported_term ( upper(scientific_code) );


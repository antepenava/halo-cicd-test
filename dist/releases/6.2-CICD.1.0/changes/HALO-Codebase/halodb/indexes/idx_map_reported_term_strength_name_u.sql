-- liquibase formatted sql
-- changeset HALODB:1764329172725 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_term_strength_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_term_strength_name_u.sql:null:c5de0add837727304b7c6fd451dc0973570cc5e1:create

create index halodb.idx_map_reported_term_strength_name_u on
    halodb.map_reported_term ( upper(strength_name) );


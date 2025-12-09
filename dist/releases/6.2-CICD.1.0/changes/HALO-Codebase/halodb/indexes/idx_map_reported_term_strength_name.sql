-- liquibase formatted sql
-- changeset HALODB:1764329172655 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_term_strength_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_term_strength_name.sql:null:194ff8c1999fe22b1fc4ed68ab7acf987f5ce97b:create

create index halodb.idx_map_reported_term_strength_name on
    halodb.map_reported_term (
        strength_name
    );


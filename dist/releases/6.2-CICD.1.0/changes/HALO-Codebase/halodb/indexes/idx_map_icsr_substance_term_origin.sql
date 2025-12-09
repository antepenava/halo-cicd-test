-- liquibase formatted sql
-- changeset HALODB:1764329171584 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_icsr_substance_term_origin.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_icsr_substance_term_origin.sql:null:7fe4c791d62f9557f904cb70a03ed72881c5af56:create

create index halodb.idx_map_icsr_substance_term_origin on
    halodb.map_icsr_substance_term (
        origin
    );


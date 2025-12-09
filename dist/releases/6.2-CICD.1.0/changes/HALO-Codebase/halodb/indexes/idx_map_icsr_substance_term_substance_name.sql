-- liquibase formatted sql
-- changeset HALODB:1764329171775 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_icsr_substance_term_substance_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_icsr_substance_term_substance_name.sql:null:f304b969c1f1aebd0e80737638a0daba8df66dd6:create

create index halodb.idx_map_icsr_substance_term_substance_name on
    halodb.map_icsr_substance_term (
        reported_substance_name
    );


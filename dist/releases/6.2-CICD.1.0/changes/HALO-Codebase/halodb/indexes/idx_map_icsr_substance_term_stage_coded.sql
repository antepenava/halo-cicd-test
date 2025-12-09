-- liquibase formatted sql
-- changeset HALODB:1764329171647 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_icsr_substance_term_stage_coded.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_icsr_substance_term_stage_coded.sql:null:efc22e672940e0b98fc38c7464090d4ad3570066:create

create index halodb.idx_map_icsr_substance_term_stage_coded on
    halodb.map_icsr_substance_term (
        stage_coded
    );


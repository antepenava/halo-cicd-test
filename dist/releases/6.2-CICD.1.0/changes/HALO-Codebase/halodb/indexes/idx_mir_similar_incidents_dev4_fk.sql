-- liquibase formatted sql
-- changeset HALODB:1764329216529 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_dev4_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_dev4_fk.sql:null:40e3538377d6b80a50b2270cf533fa0a64a3ef16:create

create index halodb.idx_mir_similar_incidents_dev4_fk on
    halodb.mir_similar_incidents (
        mir_time_period_n3_sid_id
    );


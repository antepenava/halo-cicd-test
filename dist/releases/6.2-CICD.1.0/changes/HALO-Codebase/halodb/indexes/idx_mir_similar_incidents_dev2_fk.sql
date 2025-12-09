-- liquibase formatted sql
-- changeset HALODB:1764329216392 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_dev2_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_dev2_fk.sql:null:ba2a4357717756a162c2c0b612c4cc379bcccead:create

create index halodb.idx_mir_similar_incidents_dev2_fk on
    halodb.mir_similar_incidents (
        mir_time_period_n1_sid_id
    );


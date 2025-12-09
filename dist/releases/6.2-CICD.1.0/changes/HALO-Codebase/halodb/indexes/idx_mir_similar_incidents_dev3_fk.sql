-- liquibase formatted sql
-- changeset HALODB:1764329216465 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_dev3_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_dev3_fk.sql:null:7605a1d886219f36b547c97b5a8b1f9a4f0860cb:create

create index halodb.idx_mir_similar_incidents_dev3_fk on
    halodb.mir_similar_incidents (
        mir_time_period_n2_sid_id
    );


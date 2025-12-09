-- liquibase formatted sql
-- changeset HALODB:1764329216330 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_dev1_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_dev1_fk.sql:null:7636eb159723ce65305fc562710d648de863e35a:create

create index halodb.idx_mir_similar_incidents_dev1_fk on
    halodb.mir_similar_incidents (
        mir_time_period_sid_id
    );


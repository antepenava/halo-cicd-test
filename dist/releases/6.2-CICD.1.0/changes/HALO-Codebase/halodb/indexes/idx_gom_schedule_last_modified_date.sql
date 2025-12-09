-- liquibase formatted sql
-- changeset HALODB:1764329142597 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_schedule_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_schedule_last_modified_date.sql:null:61473fc2542d75c81d94f0f312f7545004c1f7d0:create

create index halodb.idx_gom_schedule_last_modified_date on
    halodb.gom_schedule (
        last_modified_date
    );


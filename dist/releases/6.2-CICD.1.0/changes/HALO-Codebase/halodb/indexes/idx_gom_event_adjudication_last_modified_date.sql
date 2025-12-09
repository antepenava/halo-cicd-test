-- liquibase formatted sql
-- changeset HALODB:1764329129156 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_adjudication_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_adjudication_last_modified_date.sql:null:48b770293685f81228ccd7a3c0f81670f4d4845c:create

create index halodb.idx_gom_event_adjudication_last_modified_date on
    halodb.gom_event_adjudication (
        last_modified_date
    );


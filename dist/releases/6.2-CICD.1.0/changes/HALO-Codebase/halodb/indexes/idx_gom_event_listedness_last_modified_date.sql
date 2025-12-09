-- liquibase formatted sql
-- changeset HALODB:1764329129800 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_listedness_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_listedness_last_modified_date.sql:null:1d2ce95084933c13510c2b92bb50b3de52547189:create

create index halodb.idx_gom_event_listedness_last_modified_date on
    halodb.gom_event_listedness (
        last_modified_date
    );


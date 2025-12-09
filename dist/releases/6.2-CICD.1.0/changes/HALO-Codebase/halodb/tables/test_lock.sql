-- liquibase formatted sql
-- changeset HALODB:1764329719026 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\test_lock.sql
-- sqlcl_snapshot src/database/halodb/tables/test_lock.sql:null:3e43a7c90b325e7e8ae279bfb4377b99c7644907:create

create table halodb.test_lock (
    id    number,
    value varchar2(50 byte)
);

alter table halodb.test_lock add primary key ( id )
    using index enable;


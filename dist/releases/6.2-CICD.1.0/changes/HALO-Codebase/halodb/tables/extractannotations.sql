-- liquibase formatted sql
-- changeset HALODB:1764329640939 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\extractannotations.sql
-- sqlcl_snapshot src/database/halodb/tables/extractannotations.sql:null:17bdbfae604c0b07a6fa0fa124e917052b693d07:create

create table halodb.extractannotations (
    response      blob,
    search_string varchar2(255 byte)
);


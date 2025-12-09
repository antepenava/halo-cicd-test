-- liquibase formatted sql
-- changeset HALODB:1764329687932 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\master_data.sql
-- sqlcl_snapshot src/database/halodb/tables/master_data.sql:null:2f58793b61e5021776dc23bf52c1cb774dcb9f79:create

create table halodb.master_data (
    master_id number(38, 10),
    revision  number(38, 10)
);


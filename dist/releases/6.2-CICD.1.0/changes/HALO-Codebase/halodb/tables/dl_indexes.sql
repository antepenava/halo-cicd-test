-- liquibase formatted sql
-- changeset HALODB:1764329640691 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\dl_indexes.sql
-- sqlcl_snapshot src/database/halodb/tables/dl_indexes.sql:null:33c3e91ebffc5b3941fb04483bda3a7ab43126ad:create

create table halodb.dl_indexes (
    index_name varchar2(2000 char)
);


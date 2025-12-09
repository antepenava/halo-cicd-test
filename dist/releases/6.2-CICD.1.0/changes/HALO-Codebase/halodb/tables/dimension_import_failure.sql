-- liquibase formatted sql
-- changeset HALODB:1764329640506 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\dimension_import_failure.sql
-- sqlcl_snapshot src/database/halodb/tables/dimension_import_failure.sql:null:2b6a6c29b902c1a3c270024fe7429a504af34f16:create

create table halodb.dimension_import_failure (
    sr_num    number(38, 10),
    master_id number,
    revision  number,
    err_code  number,
    err_msg   varchar2(4000 char),
    db_object varchar2(4000 char),
    prod_id   number,
    event_id  number,
    err_time  timestamp(6) with time zone default systimestamp,
    entity_id number
);


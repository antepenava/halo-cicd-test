-- liquibase formatted sql
-- changeset HALODB:1764329718767 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\temp_whodd_data.sql
-- sqlcl_snapshot src/database/halodb/tables/temp_whodd_data.sql:null:4aa671cd6af0a48e52ab2b231853c0bf3f48236d:create

create table halodb.temp_whodd_data (
    master_id        number,
    revision         number,
    entity_id        number,
    id               number,
    whodrug_code     varchar2(4000 char),
    whodrug_name     varchar2(4000 char),
    whodrug_type     varchar2(4000 char),
    whodrug_name_os  varchar2(4000 char),
    whodrug_name_cmd varchar2(4000 char),
    whodrug_name_int varchar2(4000 char),
    whodrug_name_nad varchar2(4000 char)
);

alter table halodb.temp_whodd_data
    add constraint pk_temp_atc_data
        primary key ( master_id,
                      revision,
                      entity_id,
                      id )
            using index enable;


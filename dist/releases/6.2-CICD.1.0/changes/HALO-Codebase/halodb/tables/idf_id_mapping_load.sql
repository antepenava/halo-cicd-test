-- liquibase formatted sql
-- changeset HALODB:1764329684064 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idf_id_mapping_load.sql
-- sqlcl_snapshot src/database/halodb/tables/idf_id_mapping_load.sql:null:a684e8da11972e476411806ddbf1b169a332c8b4:create

create table halodb.idf_id_mapping_load (
    dddrcode           varchar2(50 char) not null disable,
    idfcode            varchar2(50 char) not null disable,
    who_dde_hd         varchar2(10 char) not null disable,
    loaded_timestamp   timestamp(6),
    last_modified_date timestamp(6) default current_timestamp not null disable,
    entity_id          number default 0 not null disable
)
no inmemory;


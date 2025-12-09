-- liquibase formatted sql
-- changeset HALODB:1764329683888 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idf_id_mapping.sql
-- sqlcl_snapshot src/database/halodb/tables/idf_id_mapping.sql:null:2180595214406eb1a7a57d708e386b010c260657:create

create table halodb.idf_id_mapping (
    dddrcode           varchar2(50 char) not null disable,
    idfcode            varchar2(50 char) not null disable,
    who_dde_hd         varchar2(10 char) not null disable,
    loaded_timestamp   timestamp(6),
    last_modified_date timestamp(6) default current_timestamp not null disable,
    entity_id          number default 0 not null disable,
    idf_id_mapping_id  number default ( halo.seq_idf_id_mapping_pk.nextval ) not null disable
)
no inmemory;


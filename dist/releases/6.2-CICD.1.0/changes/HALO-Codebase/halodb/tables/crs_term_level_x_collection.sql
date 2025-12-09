-- liquibase formatted sql
-- changeset HALODB:1764329640087 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\crs_term_level_x_collection.sql
-- sqlcl_snapshot src/database/halodb/tables/crs_term_level_x_collection.sql:null:70ec7d211f40f9f1ffdb24378a5d6edf085b409e:create

create table halodb.crs_term_level_x_collection (
    collection_id              number,
    collection_revision        number,
    term_name                  varchar2(255 char),
    code                       varchar2(20 char),
    term_level                 varchar2(4 char),
    selection_type             varchar2(10 char),
    last_modified_date         timestamp(6) not null enable,
    path                       varchar2(20 char),
    entity_id                  number not null enable,
    category                   varchar2(100 char),
    scope                      varchar2(100 char),
    weight                     varchar2(100 char),
    language_code              varchar2(5 char),
    meddra_version             number(8, 1),
    mq                         varchar2(255 byte),
    term_level_x_collection_id number not null enable
);


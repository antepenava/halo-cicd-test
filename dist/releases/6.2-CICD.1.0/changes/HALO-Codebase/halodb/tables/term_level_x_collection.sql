-- liquibase formatted sql
-- changeset HALODB:1764329718866 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\term_level_x_collection.sql
-- sqlcl_snapshot src/database/halodb/tables/term_level_x_collection.sql:null:41c2065a67ab773caeb145da9896909c06c96e2a:create

create table halodb.term_level_x_collection (
    collection_id              number,
    collection_revision        number,
    term_name                  varchar2(255 char),
    code                       varchar2(20 char),
    term_level                 varchar2(4 char),
    selection_type             varchar2(10 char),
    last_modified_date         timestamp(6) not null enable,
    path                       varchar2(20 char),
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    category                   varchar2(100 char),
    scope                      varchar2(100 char),
    weight                     varchar2(100 char),
    language_code              varchar2(5 char),
    meddra_version             number(8, 1),
    mq                         varchar2(255 byte),
    term_level_x_collection_id number default halo.seq_term_level_x_collection_pk.nextval not null enable
);

alter table halodb.term_level_x_collection
    add constraint cns_term_level_x_collection_pk primary key ( term_level_x_collection_id )
        using index enable;


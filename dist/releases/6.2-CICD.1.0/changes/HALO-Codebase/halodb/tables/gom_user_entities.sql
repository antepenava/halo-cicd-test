-- liquibase formatted sql
-- changeset HALODB:1764329673501 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_user_entities.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_user_entities.sql:null:903f8f249d312463863496e18d85eca55c8d93fc:create

create table halodb.gom_user_entities (
    entity_id            number not null enable,
    user_id              number,
    created_date         timestamp(6) default current_timestamp not null enable,
    user_orgentity_id    number,
    nullified_date       timestamp(6),
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    gom_user_entities_id number default ( halo.seq_gom_user_entities_pk.nextval ) not null enable
);

alter table halodb.gom_user_entities
    add constraint gom_user_entities_pk primary key ( entity_id,
                                                      user_id )
        using index enable;


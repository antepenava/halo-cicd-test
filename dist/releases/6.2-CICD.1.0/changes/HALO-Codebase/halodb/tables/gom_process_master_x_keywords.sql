-- liquibase formatted sql
-- changeset HALODB:1764329668344 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_master_x_keywords.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_master_x_keywords.sql:null:ef985c835cfcd08f1e22e2e1a0a92ab7359e513e:create

create table halodb.gom_process_master_x_keywords (
    master_id     number,
    keyword       varchar2(500 byte),
    context       varchar2(100 byte),
    confidence    number,
    create_time   timestamp(6) default current_timestamp,
    modified_time timestamp(6),
    id            number default halo.seq_gom_process_master_x_keywords_pk.nextval,
    score         number,
    modified_by   varchar2(255 byte),
    entity_id     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_process_master_x_keywords_pk on
    halodb.gom_process_master_x_keywords (
        id
    );

alter table halodb.gom_process_master_x_keywords
    add constraint gom_process_master_x_keywords_id_nn check ( id is not null ) enable;

alter table halodb.gom_process_master_x_keywords
    add constraint gom_process_master_x_keywords_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_process_master_x_keywords
    add constraint gom_process_master_x_keywords_pk
        primary key ( id )
            using index halodb.gom_process_master_x_keywords_pk enable;


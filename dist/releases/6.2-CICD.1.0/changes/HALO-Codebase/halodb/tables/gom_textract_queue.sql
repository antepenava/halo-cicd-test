-- liquibase formatted sql
-- changeset HALODB:1764329673285 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_textract_queue.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_textract_queue.sql:null:80aa9980208263334073750d9ce50ef43567bdce:create

create table halodb.gom_textract_queue (
    jobid                varchar2(100 char) default halo.seq_gom_textract_queue_pk.nextval not null enable,
    created              date default current_timestamp,
    completed            date,
    master_id            number,
    ws_response          clob,
    object_store_ref_key varchar2(500 byte),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_textract_queue_pk on
    halodb.gom_textract_queue (
        jobid
    );

alter table halodb.gom_textract_queue
    add constraint gom_textract_queue_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_textract_queue
    add constraint gom_textract_queue_pk
        primary key ( jobid )
            using index halodb.gom_textract_queue_pk enable;


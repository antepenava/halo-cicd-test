-- liquibase formatted sql
-- changeset HALODB:1764329650429 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_ack_imp_queue.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_ack_imp_queue.sql:null:bfe9e849a494f43421fab20775dceca53ca2f2a3:create

create table halodb.gom_e2br3_ack_imp_queue (
    xml_record_id  varchar2(20 char) default halo.seq_gom_e2br3_ack_imp_queue_pk.nextval,
    xml_file_name  varchar2(100 char) not null enable,
    xml_data       clob,
    xml_load_date  timestamp(6),
    subm_master_id number,
    processed      date,
    entity_id      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.pk_ack_imp_queue on
    halodb.gom_e2br3_ack_imp_queue (
        xml_record_id
    );

alter table halodb.gom_e2br3_ack_imp_queue
    add constraint pk_ack_imp_queue
        primary key ( xml_record_id )
            using index halodb.pk_ack_imp_queue enable;


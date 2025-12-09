-- liquibase formatted sql
-- changeset HALODB:1764329660904 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_event_adjudication.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_event_adjudication.sql:null:ab7634613cfcf93bdad928f33efc0e11e042f841:create

create table halodb.gom_event_adjudication (
    gom_event_adjudication_id number default halo.seq_gom_event_adjudication_pk.nextval not null enable,
    master_id                 number not null enable,
    revision                  number not null enable,
    seq_num                   number,
    event_adjudication_result varchar2(2000 char),
    grade                     varchar2(2000 char),
    last_modified_date        timestamp(6),
    entity_id                 number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    event_pt                  number,
    adjudication_scale        number
);

create unique index halodb.idx_gom_event_adjudication_pk on
    halodb.gom_event_adjudication (
        gom_event_adjudication_id
    );

alter table halodb.gom_event_adjudication
    add constraint pk_gom_event_adjudication
        primary key ( gom_event_adjudication_id )
            using index halodb.idx_gom_event_adjudication_pk enable;


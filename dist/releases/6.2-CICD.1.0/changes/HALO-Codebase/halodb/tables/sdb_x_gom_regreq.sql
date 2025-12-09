-- liquibase formatted sql
-- changeset HALODB:1764329716822 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\sdb_x_gom_regreq.sql
-- sqlcl_snapshot src/database/halodb/tables/sdb_x_gom_regreq.sql:null:b8cd5033cefe10acd6a7b7c1dc0b290d6000ddb3:create

create table halodb.sdb_x_gom_regreq (
    id                 number default halo.argus_x_gom_regreq_seq.nextval,
    regreq_id          number,
    argus_reg_rep_id   number,
    updated            date not null enable,
    argus_reg_rep_name varchar2(200 char),
    processed          timestamp(6),
    errormsg           varchar2(4000 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.argus_x_gom_regreq_pk on
    halodb.sdb_x_gom_regreq (
        id
    );

alter table halodb.sdb_x_gom_regreq
    add constraint argus_x_gom_regreq_pk
        primary key ( id )
            using index halodb.argus_x_gom_regreq_pk enable;

alter table halodb.sdb_x_gom_regreq
    add constraint sdb_x_gom_regreq_id_nn check ( id is not null ) enable;


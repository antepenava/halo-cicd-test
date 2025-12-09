-- liquibase formatted sql
-- changeset HALODB:1764329702634 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_psr_id.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_psr_id.sql:null:037d0e2db9958a5dc2d5629b086b17cfc2316eef:create

create table halodb.mir_psr_id (
    mir_psr_id_id      number default halo.seq_mir_psr_id_pk.nextval not null enable,
    mir_admin_info_id  number not null enable,
    psrid_value        varchar2(50 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_psr_id on
    halodb.mir_psr_id (
        mir_psr_id_id
    );

alter table halodb.mir_psr_id
    add constraint pk_mir_psr_id
        primary key ( mir_psr_id_id )
            using index halodb.pk_mir_psr_id enable;

